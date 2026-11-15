

REPORT_FILE="/var/www/html/viikko3/index.html"


CURRENT_DATE=$(date '+%d-%m-%Y %H:%M:%S %Z')
SERVER_UPTIME=$(uptime -p)

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

TOTAL_RAM=$(free -g | awk '/^Mem:/ {print $2 "GB"}')
AVAILABLE_RAM=$(free -g | awk '/^Mem:/ {print $7 "GB"}')

get_disk_status() {
    if [ "$1" -lt 80 ]; then
        echo "OK"
    else
        echo "WARNING"
    fi
}


DISK_STATUS=$(get_disk_status "$DISK_USAGE")

cat <<EOF > "$REPORT_FILE"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Week 3</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 40px 20px;
            background: #111111;
            color: #eeeeee;
            font-family: Arial, sans-serif;
        }

        .container {
            max-width: 850px;
            margin: auto;
        }

        h1 {
            color: #ff8c00;
        }

        .subtitle {
            color: #999999;
            margin-bottom: 35px;
        }

        .report {
            background: #1c1c1c;
            border: 1px solid #333333;
            border-radius: 10px;
            padding: 25px;
        }

        .item {
            padding: 18px 0;
            border-bottom: 1px solid #333333;
        }

        .item:last-child {
            border-bottom: none;
        }

        .label {
            color: #999999;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .value {
            font-size: 20px;
            font-weight: bold;
        }

        .status-ok {
            color: #55d98b;
        }

        .status-warning {
            color: #ff5555;
        }

        .footer {
            margin-top: 25px;
            color: #777777;
            font-size: 12px;
            text-align: center;
        }
    </style>
</head>

<body>
    <div class="container">

        <h1>Week 3 - Bash and a Server Status Report</h1>
        <div class="report">

            <div class="item">
                <div class="label">REPORT GENERATED</div>
                <div class="value">$CURRENT_DATE</div>
            </div>

            <div class="item">
                <div class="label">SERVER UPTIME</div>
                <div class="value">$SERVER_UPTIME</div>
            </div>

            <div class="item">
                <div class="label">ROOT FILESYSTEM DISK USAGE</div>
                <div class="value">$DISK_USAGE%</div>
            </div>

            <div class="item">
                <div class="label">DISK SPACE STATUS</div>
                <div class="value $(if [ "$DISK_STATUS" = "OK" ]; then echo "status-ok"; else echo "status-warning"; fi)">
                    ($DISK_USAGE%) $DISK_STATUS
                </div>
            </div>

            <div class="item">
                <div class="label">TOTAL RAM</div>
                <div class="value">$TOTAL_RAM</div>
            </div>

            <div class="item">
                <div class="label">AVAILABLE RAM</div>
                <div class="value">$AVAILABLE_RAM</div>
            </div>

        </div>
	<div style="text-align: center; margin-top: 30px;">

    <a href="/viikko2/" style="
        display: inline-block;
        background: #ff8c00;
        color: #111111;
        padding: 12px 25px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
        transition: background 0.2s;
    ">
        Back to week 2
    </a>

</div>
    </div>
</body>
</html>
EOF
