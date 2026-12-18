-- ============================================================================
-- Snippets
-- ============================================================================

vim.keymap.set("n", "<leader>gc1", function()
  local html_template = [[
<!DOCTYPE html>
<!-- Created as an example by https://github.com/mcphee11 Version 6.0 -->
<html>
  <head>
    <meta name="robots" content="noindex" />
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title></title>
    <meta name="Template" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
    href="https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,400;0,600;0,700;1,400&family=Urbanist:wght@600;700&display=swap"
    rel="stylesheet">
    <!-- Genesys CSS https://spark.genesys.com/ In PROD set a version https://www.jsdelivr.com/package/npm/genesys-spark-components -->
    <link href="https://cdn.jsdelivr.net/npm/genesys-spark-components@4.268.0/dist/genesys-webcomponents/genesys-webcomponents.min.css" rel="stylesheet" />
    <script type="module" src="https://cdn.jsdelivr.net/npm/genesys-spark-components@4.268.0/dist/genesys-webcomponents/genesys-webcomponents.esm.min.js"></script>
  </head>
  <body>
    <script type="module">
      'use strict' //Enables strict mode is JavaScript
      import {GenesysPKCEClient} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/client.min.js'
      import {getUsersMe} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/users.min.js'

      let url = new URL(document.location.href)
      let gc_region = url.searchParams.get('gc_region')
      let gc_clientId = url.searchParams.get('gc_clientId')
      let gc_redirectUrl = url.searchParams.get('gc_redirectUrl')

      //Getting and setting the GC details from dynamic URL and session storage
      gc_region ? sessionStorage.setItem('gc_region', gc_region) : gc_region = sessionStorage.getItem('gc_region')
      gc_clientId ? sessionStorage.setItem('gc_clientId', gc_clientId) : gc_clientId = sessionStorage.getItem('gc_clientId')
      gc_redirectUrl ? sessionStorage.setItem('gc_redirectUrl', gc_redirectUrl) : gc_redirectUrl = sessionStorage.getItem('gc_redirectUrl')

        try {
          const c = new GenesysPKCEClient({
            region: gc_region,
            clientId: gc_clientId,
            redirectUri: gc_redirectUrl,
            storageType: 'local',
          });
          // Only pop login when no valid cached token is present
          if (!c.hasValidSession()) {
            console.log('%cLogging in to Genesys Cloud', 'color: green')
            await c.loginPopup({redirectUri: gc_redirectUrl})
          } else {
            console.log('%cAlready Logged into Genesys Cloud', 'color: green')
          }
          const user = await getUsersMe(c)
          console.log(user)

          //Enter in starting code.

        } catch (err) {
          console.log('Error: ', err)
        }
    </script>
  </body>
</html>
        ]]
  vim.fn.setreg('a', html_template, 'v')
  -- Paste the content from register "a"
  vim.cmd('normal! "ap')
end, { desc = "Genesys Cloud Basic" })

vim.keymap.set("n", "<leader>gc2", function()
  local html_template = [[
<!DOCTYPE html>
<!-- Created as an example by https://github.com/mcphee11 Version 6.0 -->
<html>
  <head>
    <meta name="robots" content="noindex" />
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title></title>
    <meta name="Template" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
    href="https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,400;0,600;0,700;1,400&family=Urbanist:wght@600;700&display=swap"
    rel="stylesheet">
    <!-- Genesys CSS https://spark.genesys.com/ In PROD set a version https://www.jsdelivr.com/package/npm/genesys-spark-components -->
    <link href="https://cdn.jsdelivr.net/npm/genesys-spark-components@4.268.0/dist/genesys-webcomponents/genesys-webcomponents.min.css" rel="stylesheet" />
    <script type="module" src="https://cdn.jsdelivr.net/npm/genesys-spark-components@4.268.0/dist/genesys-webcomponents/genesys-webcomponents.esm.min.js"></script>
  </head>
  <body>
    <script type="module">
      'use strict' //Enables strict mode is JavaScript
      import {GenesysPKCEClient} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/client.min.js'
      import {getUsersMe} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/users.min.js'
      import {postNotificationsChannels, postNotificationsChannelSubscriptions} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/notifications.min.js'

      let url = new URL(document.location.href)
      let gc_region = url.searchParams.get('gc_region')
      let gc_clientId = url.searchParams.get('gc_clientId')
      let gc_redirectUrl = url.searchParams.get('gc_redirectUrl')
      let gc_conversationId = url.searchParams.get('gc_conversationId')
      let userId

      //Getting and setting the GC details from dynamic URL and session storage
      gc_region ? sessionStorage.setItem('gc_region', gc_region) : (gc_region = sessionStorage.getItem('gc_region'))
      gc_clientId ? sessionStorage.setItem('gc_clientId', gc_clientId) : (gc_clientId = sessionStorage.getItem('gc_clientId'))
      gc_redirectUrl ? sessionStorage.setItem('gc_redirectUrl', gc_redirectUrl) : (gc_redirectUrl = sessionStorage.getItem('gc_redirectUrl'))
      gc_conversationId ? sessionStorage.setItem('gc_conversationId', gc_conversationId) : (gc_conversationId = sessionStorage.getItem('gc_conversationId'))

        try {
          const c = new GenesysPKCEClient({
            region: gc_region,
            clientId: gc_clientId,
            redirectUri: gc_redirectUrl,
            storageType: 'local',
          });
          // Only pop login when no valid cached token is present
          if (!c.hasValidSession()) {
            console.log('%cLogging in to Genesys Cloud', 'color: green')
            await c.loginPopup({redirectUri: gc_redirectUrl})
          } else {
            console.log('%cAlready Logged into Genesys Cloud', 'color: green')
          }
          //GET Current UserId
          const user = await getUsersMe(c)
          console.log(user)
          userId = user.id

          for (let counter = 0; counter < 3; counter++) {
            let wss = await createWss(c)
            if (wss) {
              break
            }
          }

          //Enter in additional starting code.
        } catch (err) {
          console.log('Error: ', err)
        }

      async function createWss(c) {
          try {
            //Need to store wss as only can have 15 per agent. Also bad practice to create multiply
            if (sessionStorage.getItem('gc_channelid')) {
              console.log('channelid already exists...')
              var channelid = sessionStorage.getItem('gc_channelid')

              let callsTopic = `v2.users.${userId}.conversations.calls`
              // prettier-ignore
              await postNotificationsChannelSubscriptions(c, channelid, [{id: callsTopic}])
              console.log(`%cSubscribed to topic ${callsTopic}`, 'color: green')
            } else {
              let channel = await postNotificationsChannels(c)
              console.log('Created Notification Channel: ', channel)

              let callsTopic = `v2.users.${userId}.conversations.calls`
              // prettier-ignore
              await postNotificationsChannelSubscriptions(c, channel.id, [{id: callsTopic}])
              console.log(`Subscribed to topic ${callsTopic}`)
              sessionStorage.setItem('gc_channelid', channel.id)
            }
          } catch (err) {
            console.error('Notification Error: ', err)
            console.warn('Clearing channelId')
            sessionStorage.removeItem('gc_channelId')
            return false
          }

          //Create websocket for events
          try {
            let socket = new WebSocket(`wss://streaming.${gc_region}/channels/${sessionStorage.getItem('gc_channelid')}`)

            socket.onmessage = async function (event) {
              let details = JSON.parse(event.data)

              gc_conversationId ? console.log('wss conversationId: ', gc_conversationId) : null
              details?.eventBody?.message === 'WebSocket Heartbeat' ? console.log('%c%s Heartbeat', 'color: red', '❤️') : console.log(details)
              //if Message notification
              if (details.topicName.includes('calls')) {
                console.log('Messaging Notification: ', details)
                // prettier-ignore
                let agentParticipant = details.eventBody.participants.slice().reverse().find(p => p.purpose === 'agent' && p.state === 'connected')
                if (agentParticipant) {
                }
              }
            }
            console.log(`Waiting for events on wss://streaming.${gc_region}/channels/${sessionStorage.getItem('gc_channelid')}`)
          } catch (err) {
            console.error('Websocket error: ', err)
            console.warn('Clearing channelId')
            sessionStorage.removeItem('gc_channelId')
            return false
          }
          return true
        }
    </script>
  </body>
</html>
        ]]
  vim.fn.setreg('a', html_template, 'v')
  -- Paste the content from register "a"
  vim.cmd('normal! "ap')
end, { desc = "Genesys Cloud Advanced" })

vim.keymap.set("n", "<leader>gc3", function()
  local html_template = [[
<!DOCTYPE html>
<!-- Created as an example by https://github.com/mcphee11 Version 6.0 -->
<html>
  <head>
    <meta name="robots" content="noindex" />
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title></title>
    <meta name="Template" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
    href="https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,400;0,600;0,700;1,400&family=Urbanist:wght@600;700&display=swap"
    rel="stylesheet">
    <!-- Genesys CSS https://spark.genesys.com/ In PROD set a version https://www.jsdelivr.com/package/npm/genesys-spark-components -->
    <link href="https://cdn.jsdelivr.net/npm/genesys-spark-components@4.268.0/dist/genesys-webcomponents/genesys-webcomponents.min.css" rel="stylesheet" />
    <script type="module" src="https://cdn.jsdelivr.net/npm/genesys-spark-components@4.268.0/dist/genesys-webcomponents/genesys-webcomponents.esm.min.js"></script>
    <script src="https://sdk-cdn.mypurecloud.com/client-apps/2.6.7/purecloud-client-app-sdk.js"></script>
  </head>
  <body>
    <div style="display: inline-flex">
      <gux-dropdown filter-type="starts-with" placeholder="UTC-00:00" id="timeZone" style="width: 150px; padding: 8px">
        <gux-listbox aria-label="Time Zone">
          <gux-option value="-12:00">UTC-12:00</gux-option><gux-option value="-11:00">UTC-11:00</gux-option><gux-option value="-10:00">UTC-10:00</gux-option
          ><gux-option value="-09:30">UTC-09:30</gux-option><gux-option value="-09:00">UTC-09:00</gux-option><gux-option value="-08:00">UTC-08:00</gux-option
          ><gux-option value="-07:00">UTC-07:00</gux-option><gux-option value="-06:00">UTC-06:00</gux-option><gux-option value="-05:00">UTC-05:00</gux-option
          ><gux-option value="-04:00">UTC-04:00</gux-option><gux-option value="-03:30">UTC-03:30</gux-option><gux-option value="-03:00">UTC-03:00</gux-option
          ><gux-option value="-02:00">UTC-02:00</gux-option><gux-option value="-01:00">UTC-01:00</gux-option><gux-option value="-00:00">UTC+00:00</gux-option
          ><gux-option value="+00:00">UTC+00:00</gux-option><gux-option value="+01:00">UTC+01:00</gux-option><gux-option value="+02:00">UTC+02:00</gux-option
          ><gux-option value="+03:00">UTC+03:00</gux-option><gux-option value="+03:30">UTC+03:30</gux-option><gux-option value="+04:00">UTC+04:00</gux-option
          ><gux-option value="+04:30">UTC+04:30</gux-option><gux-option value="+05:00">UTC+05:00</gux-option><gux-option value="+05:30">UTC+05:30</gux-option
          ><gux-option value="+05:45">UTC+05:45</gux-option><gux-option value="+06:00">UTC+06:00</gux-option><gux-option value="+06:30">UTC+06:30</gux-option
          ><gux-option value="+07:00">UTC+07:00</gux-option><gux-option value="+08:00">UTC+08:00</gux-option><gux-option value="+08:45">UTC+08:45</gux-option
          ><gux-option value="+09:00">UTC+09:00</gux-option><gux-option value="+09:30">UTC+09:30</gux-option><gux-option value="+10:00">UTC+10:00</gux-option
          ><gux-option value="+10:30">UTC+10:30</gux-option><gux-option value="+11:00">UTC+11:00</gux-option><gux-option value="+12:00">UTC+12:00</gux-option
          ><gux-option value="+12:45">UTC+12:45</gux-option><gux-option value="+13:00">UTC+13:00</gux-option><gux-option value="+14:00">UTC+14:00</gux-option>
        </gux-listbox>
      </gux-dropdown>
      <gux-datepicker id="datepicker" style="padding: 8px" mode="range" value="" number-of-months="2"></gux-datepicker>
      <gux-button style="padding: 8px" accent="secondary" id="thisMonth">This Month</gux-button>
      <gux-button style="padding: 8px" accent="secondary" id="last30days">Last 30 Days</gux-button>
      <gux-button style="padding: 8px" accent="primary" id="getData">Search</gux-button>
      <gux-button style="padding: 8px" accent="secondary" id="clearData">Clear</gux-button>
      <gux-button id="download" style="padding: 8px; display: none" accent="ghost">Download</gux-button>
    </div>
    <div></div>
    <div id="spinner" style="justify-self: center; padding: 8px; display: none">
      <gux-radial-loading id="loading" class="loading" screenreader-text="Loading..."></gux-radial-loading>
    </div>
    <div id="tableLocation" style="padding: 8px"></div>
    <script type="module">
      'use strict' //Enables strict mode is JavaScript
      import {GenesysPKCEClient} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/client.min.js'
      import {postAnalyticsConversationsDetailsQuery} from 'https://mcphee11.github.io/genesys-cloud-js-sdk/v0.1.1/min/analytics.min.js'

      let url = new URL(document.location.href)
      let gc_region = url.searchParams.get('gc_region')
      let gc_clientId = url.searchParams.get('gc_clientId')
      let gc_redirectUrl = url.searchParams.get('gc_redirectUrl')
      let csvRows = []

      //Getting and setting the GC details from dynamic URL and session storage
      gc_region ? sessionStorage.setItem('gc_region', gc_region) : gc_region = sessionStorage.getItem('gc_region')
      gc_clientId ? sessionStorage.setItem('gc_clientId', gc_clientId) : gc_clientId = sessionStorage.getItem('gc_clientId')
      gc_redirectUrl ? sessionStorage.setItem('gc_redirectUrl', gc_redirectUrl) : gc_redirectUrl = sessionStorage.getItem('gc_redirectUrl')

      // Configure Client App
      const ClientApp = window.purecloud.apps.ClientApp
      const myClientApp = new ClientApp({
        pcEnvironment: gc_region,
      })

        try {
          const c = new GenesysPKCEClient({
            region: gc_region,
            clientId: gc_clientId,
            redirectUri: gc_redirectUrl,
            storageType: 'local',
          });
          // Only pop login when no valid cached token is present
          if (!c.hasValidSession()) {
            console.log('%cLogging in to Genesys Cloud', 'color: green')
            await c.loginPopup({redirectUri: gc_redirectUrl})
          } else {
            console.log('%cAlready Logged into Genesys Cloud', 'color: green')
          }
          getUTCOffset()
          thisMonth()
          // getData(c) // Uncomment this line to get data on load

          document.getElementById('thisMonth').addEventListener('click', thisMonth)
          document.getElementById('last30days').addEventListener('click', last30days)
          document.getElementById('getData').addEventListener('click', function () {getData(c)})
          document.getElementById('clearData').addEventListener('click', clearData)
          document.getElementById('download').addEventListener('click', buildCsv)
        } catch (err) {
          console.log('Error: ', err)
        }

      function last30days() {
        let today = new Date()
        let aMonthAgo = new Date()
        aMonthAgo.setMonth(aMonthAgo.getMonth() - 1)
        // prettier-ignore
        document.getElementById('datepicker').value = `${aMonthAgo.getFullYear()}-${String(aMonthAgo.getMonth() + 1).padStart(2, '0')}-${String(aMonthAgo.getDate()).padStart(2,'0')}/${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-${String(today.getDate()).padStart(2, '0')}`
      }

      function thisMonth() {
        let today = new Date()
        // prettier-ignore
        document.getElementById('datepicker').value = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-01/${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2,'0')}-${String(today.getDate()).padStart(2, '0')}`
      }

      function getUTCOffset() {
        const now = new Date()
        const offsetMinutes = now.getTimezoneOffset()
        const offsetHours = -offsetMinutes / 60 // Invert for standard UTC offset representation

        let offsetString = ''
        if (offsetHours === 0) {
          offsetString = '+00:00'
        } else {
          const sign = offsetHours > 0 ? '+' : '-'
          const absHours = Math.abs(Math.floor(offsetHours))
          const minutes = Math.abs(Math.floor((offsetHours - absHours) * 60))
          const hoursString = absHours.toString().padStart(2, '0')
          const minutesString = minutes.toString().padStart(2, '0')
          offsetString = `${sign}${hoursString}:${minutesString}`
        }
        document.getElementById('timeZone').value = offsetString
      }

      // download csv
      function buildCsv() {
        let csvContent = 'data:text/csv;charset=utf-8,' + csvRows.map((e) => e.join(',')).join('\r\n')
        const encodedUri = encodeURI(csvContent)
        const link = document.createElement('a')
        link.setAttribute('href', encodedUri)
        link.setAttribute('download', 'report.csv')
        document.body.appendChild(link)
        link.click()
      }

      async function clearData() {
        console.log('%cClearing data', 'color: green')
        document.getElementById('tableLocation').innerHTML = ''
        document.getElementById('spinner').style.display = 'none'
        document.getElementById('download').style.display = 'none'
        csvRows = []
      }

      function notification(type, message) {
        if (window.location !== window.parent.location) {
          // if in an iframe
          myClientApp.alerting.showToastPopup(type, message)
          return
        }
        window.alert(message)
        return
      }

      // dynamic table creation
      async function buildTableRows(rows) {
        for (const row of rows) {
          let tableBody = document.getElementById('tableBody')
          if (!tableBody) {
            // create the top table row if its not already there
            console.log('Creating table')
            let top = document.getElementById('tableLocation')
            let guxTable = document.createElement('gux-table')
            let table = document.createElement('table')
            let header = document.createElement('thead')
            let headerRow = document.createElement('tr')
            let tbody = document.createElement('tbody')

            headerRow.setAttribute('data-row-id', 'head')
            tbody.setAttribute('id', 'tableBody')
            table.setAttribute('slot', 'data')
            guxTable.setAttribute('resizable-columns', '')

            header.appendChild(headerRow)
            guxTable.appendChild(table)
            table.appendChild(header)
            table.appendChild(tbody)

            // create column names on first row
            for (const item of row) {
              let th = document.createElement('th')
              th.setAttribute('data-column-name', item)
              th.style.textWrap = 'auto'
              th.innerHTML = item
              th.title = item
              headerRow.appendChild(th)
            }
            top.appendChild(guxTable)
            continue
          }
          if (tableBody) {
            // add data to the row
            let tr = document.createElement('tr')
            for (const item of row) {
              let column = document.createElement('td')
              column.innerHTML = item
              tr.appendChild(column)
            }
            tableBody.appendChild(tr)
          }
        }
      }

      async function getData(c) {
        console.log('%cGetting data', 'color: green')
        csvRows = []
        document.getElementById('tableLocation').innerHTML = ''
        document.getElementById('spinner').style.display = 'block'
        // TODO: ENTER IN YOUR CODE HERE (EXAMPLE WITH PAGINATION)
        let pageNumber = 1
        try {
          const conversations = await getConversations(c, pageNumber)
          console.log('Conversations page1: ', conversations)
          if (conversations.totalHits > 100) {
            while (pageNumber < Math.ceil(conversations.totalHits / 100)) {
              pageNumber++
              const nextConversations = await getConversations(c, pageNumber)
              conversations.conversations = conversations.conversations.concat(nextConversations.conversations)
            }
          }

          for (const conv of conversations.conversations) {
            // add the column names to the first row
            if (csvRows.length === 0) {
              csvRows.push(['ConversationId'])
              csvRows[0].push('Media Type')
              csvRows[0].push('Start Date')
            }
            // add the data to the row
            csvRows.push([conv.conversationId])
            csvRows[csvRows.length - 1].push(conv.participants[0].sessions[0].mediaType)
            csvRows[csvRows.length - 1].push(new Date(conv.conversationStart).toLocaleString().replace(',', ' '))
          }
          console.log(csvRows)
          await buildTableRows(csvRows)
          document.getElementById('spinner').style.display = 'none'
          document.getElementById('download').style.display = 'block'
        } catch (err) {
          console.log('Error: ', err)
          notification('Error', `Error: ${err}`)
        }
      }

      async function getConversations(c, pageNumber) {
        // TODO: your query
        // ------------- EXAMPLE ------------------
        let conversations = await postAnalyticsConversationsDetailsQuery(c, {
          // prettier-ignore
          interval: `${document.getElementById('datepicker').value.split('/')[0]}T00:00:00${document.getElementById('timeZone').value}/${document.getElementById('datepicker').value.split('/')[1]}T23:59:59${document.getElementById('timeZone').value}`,
          paging: {
            pageSize: 100,
            pageNumber: pageNumber,
          },
          segmentFilters: [
            {
              type: 'and',
              predicates: [
                {
                  dimension: 'mediaType',
                  value: 'voice',
                },
              ],
            },
          ],
          orderBy: 'conversationStart',
        })
        // ------------- EXAMPLE ------------------
        return conversations
      }
    </script>
  </body>
</html>
        ]]
  vim.fn.setreg('a', html_template, 'v')
  -- Paste the content from register "a"
  vim.cmd('normal! "ap')
end, { desc = "Genesys Cloud Reporting" })
