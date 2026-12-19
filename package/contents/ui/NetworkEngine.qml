import QtQuick
import org.kde.plasma.plasma5support as Plasma5Support

Item {
    id: hubEngine

    visible: false

    property bool enabledOnline: false
    property bool automatic: false

    property bool loading: false

    property double lastRequestTime: 0

    readonly property int minimumRequestGap: 5000

    // IR-MB Smart Refresh Engine
    readonly property bool smartEnabled:
        enabledOnline && automatic

    property bool monitorReady: false
    property bool monitorBusy: false
    property string activeMonitor: ""
    property int monitorSequence: 0
    property bool pendingChange: false
    property bool monitorWarned: false

    readonly property int debounceDelay: 3000
    readonly property int fallbackInterval: 300000

    // Linux RTNETLINK groups:
    // LINK, IPv4/IPv6 ADDRESS and ROUTE.
    //
    // Wait for a local event or up to 30 seconds.
    // No IP address or interface name is returned.
    readonly property string monitorCommand:
        "/usr/bin/timeout 35s /usr/bin/python -u -c '" +
        "import socket,select;" +
        "s=socket.socket(socket.AF_NETLINK," +
        "socket.SOCK_RAW,0);" +
        "s.bind((0,0x551));" +
        "r=select.select([s],[],[],30)[0];" +
        "print(1 if r else 0);" +
        "s.close()" +
        "'"

    function startMonitor() {
        if (!monitorReady ||
            !smartEnabled ||
            monitorBusy) {
            return
        }

        monitorSequence += 1

        activeMonitor =
            monitorCommand + " " +
            String(monitorSequence)

        monitorBusy = true

        monitorWatchdog.restart()
        monitorSource.connectSource(activeMonitor)
    }

    function stopMonitor() {
        monitorRetry.stop()
        monitorWatchdog.stop()
        debounceTimer.stop()

        pendingChange = false

        const previous = activeMonitor

        activeMonitor = ""
        monitorBusy = false

        if (previous.length > 0) {
            monitorSource.disconnectSource(previous)
        }
    }

    function scheduleMonitor(delay) {
        if (!smartEnabled || !monitorReady) {
            return
        }

        monitorRetry.interval = delay
        monitorRetry.restart()
    }

    function networkChanged() {
        if (!smartEnabled) {
            return
        }

        pendingChange = true
        debounceTimer.interval = debounceDelay
        debounceTimer.restart()
    }

    function processPendingChange() {
        if (!smartEnabled || !pendingChange) {
            return
        }

        if (loading) {
            debounceTimer.interval = 500
            debounceTimer.restart()
            return
        }

        const elapsed = Date.now() - lastRequestTime

        if (elapsed >= 0 &&
            elapsed < minimumRequestGap) {

            debounceTimer.interval =
                minimumRequestGap - elapsed + 100

            debounceTimer.restart()
            return
        }

        pendingChange = false
        refresh()
    }

    function refreshOnOpen() {
        if (!smartEnabled ||
            loading ||
            pendingChange) {
            return
        }

        const age = Date.now() - lastRequestTime

        if (age < 0 || age >= 10000) {
            refresh()
        }
    }

    function fallbackRefresh() {
        if (!smartEnabled ||
            loading ||
            pendingChange) {
            return
        }

        const age = Date.now() - lastRequestTime

        if (age < 0 ||
            age >= fallbackInterval) {
            refresh()
        }
    }

    property bool available: false
    property bool failed: false

    property string ip: ""
    property string country: ""
    property string countryCode: ""
    property string city: ""
    property string region: ""
    property string isp: ""
    property string timezone: ""
    property string ipType: ""
    property string lastUpdate: ""

    readonly property string request:
        "/usr/bin/curl -fsS --connect-timeout 5 " +
        "--max-time 10 https://ipwho.is/"

    readonly property string flag:
        makeFlag(countryCode)

    function makeFlag(code) {

        if (!/^[A-Z]{2}$/.test(code)) {
            return ""
        }

        return String.fromCodePoint(
            0x1F1E6 + code.charCodeAt(0) - 65,
            0x1F1E6 + code.charCodeAt(1) - 65
        )
    }

    function safeText(value) {
        if (typeof value !== "string") {
            return "Unknown"
        }

        const text = value.trim()

        return text.length > 0
            ? text.slice(0, 100)
            : "Unknown"
    }

    function clearData() {
        available = false

        ip = ""
        country = ""
        countryCode = ""
        city = ""
        region = ""
        isp = ""
        timezone = ""
        ipType = ""
        lastUpdate = ""
    }

    function refresh() {

        if (!enabledOnline || loading) {
            return
        }

        const now = Date.now()

        if (
            now >= lastRequestTime &&
            now - lastRequestTime < minimumRequestGap
        ) {
            return
        }

        lastRequestTime = now

        if (smartEnabled && monitorReady) {
            fallbackTimer.restart()
        }

        loading = true
        failed = false

        watchdog.restart()
        executable.connectSource(request)
    }

    function handleResult(data) {

        if (!enabledOnline) {
            return
        }

        if (Number(data["exit code"]) !== 0) {
            failed = true
            return
        }

        try {

            const result = JSON.parse(
                String(data["stdout"])
            )

            if (
                result.success !== true ||
                typeof result.ip !== "string" ||
                typeof result.country_code !== "string"
            ) {
                failed = true
                return
            }

            const code =
                result.country_code.toUpperCase()

            if (!/^[A-Z]{2}$/.test(code)) {
                failed = true
                return
            }

            countryCode = code

            country = safeText(result.country)
            ip = safeText(result.ip)
            city = safeText(result.city)
            region = safeText(result.region)
            ipType = safeText(result.type)

            isp = result.connection
                ? safeText(result.connection.isp)
                : "Unknown"

            timezone = result.timezone
                ? safeText(result.timezone.id)
                : "Unknown"

            lastUpdate = Qt.formatTime(
                new Date(),
                "HH:mm:ss"
            )

            available = true
            failed = false

        } catch (error) {

            failed = true

            console.warn(
                "IR-MB: Invalid geolocation response"
            )
        }
    }

    Plasma5Support.DataSource {
        id: executable

        engine: "executable"

        connectedSources: []

        onNewData: function(sourceName, data) {

            disconnectSource(sourceName)

            if (sourceName !== hubEngine.request) {
                return
            }

            watchdog.stop()

            hubEngine.loading = false

            if (hubEngine.enabledOnline) {
                hubEngine.handleResult(data)
            }
        }
    }

    Timer {
        id: watchdog

        interval: 15000
        repeat: false

        onTriggered: {
            executable.disconnectSource(hubEngine.request)

            hubEngine.loading = false
            hubEngine.failed = true
        }
    }


    Plasma5Support.DataSource {
        id: monitorSource

        engine: "executable"
        connectedSources: []

        onNewData: function(sourceName, data) {
            if (sourceName !== hubEngine.activeMonitor) {
                disconnectSource(sourceName)
                return
            }

            hubEngine.activeMonitor = ""
            hubEngine.monitorBusy = false

            monitorWatchdog.stop()
            disconnectSource(sourceName)

            if (!hubEngine.smartEnabled) {
                return
            }

            const exitCode =
                Number(data["exit code"])

            const output =
                String(data["stdout"]).trim()

            if (exitCode === 0 &&
                (output === "1" || output === "0")) {

                hubEngine.monitorWarned = false

                if (output === "1") {
                    hubEngine.networkChanged()
                }

                hubEngine.scheduleMonitor(200)

            } else {
                if (!hubEngine.monitorWarned) {
                    console.warn(
                        "IR-MB: Network monitor unavailable; " +
                        "fallback refresh remains enabled."
                    )

                    hubEngine.monitorWarned = true
                }

                hubEngine.scheduleMonitor(30000)
            }
        }
    }

    Timer {
        id: monitorRetry

        interval: 200
        repeat: false

        onTriggered: hubEngine.startMonitor()
    }

    Timer {
        id: monitorWatchdog

        interval: 40000
        repeat: false

        onTriggered: {
            const previous = hubEngine.activeMonitor

            hubEngine.activeMonitor = ""
            hubEngine.monitorBusy = false

            if (previous.length > 0) {
                monitorSource.disconnectSource(previous)
            }

            hubEngine.scheduleMonitor(10000)
        }
    }

    Timer {
        id: debounceTimer

        interval: 3000
        repeat: false

        onTriggered: hubEngine.processPendingChange()
    }

    Timer {
        id: fallbackTimer

        interval: hubEngine.fallbackInterval
        repeat: true

        running:
            hubEngine.monitorReady &&
            hubEngine.smartEnabled

        onTriggered: hubEngine.fallbackRefresh()
    }

    onSmartEnabledChanged: {
        if (!monitorReady) {
            return
        }

        if (smartEnabled) {
            scheduleMonitor(100)
        } else {
            stopMonitor()
        }
    }



    onEnabledOnlineChanged: {

        if (!enabledOnline) {

            watchdog.stop()

            executable.disconnectSource(request)

            loading = false
            failed = false

            lastRequestTime = 0

            clearData()
        }
    }

    Component.onCompleted: {
        monitorReady = true

        if (smartEnabled) {
            scheduleMonitor(100)

            Qt.callLater(function() {
                if (hubEngine.smartEnabled) {
                    hubEngine.refresh()
                }
            })
        }
    }

    Component.onDestruction: {
        monitorReady = false
        stopMonitor()
    }
}
