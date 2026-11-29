-- F1 키를 누를 때 실행되는 명령어 등록
RegisterCommand('getcoord', function()
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    local heading = GetEntityHeading(playerPed)

    -- vector3 형태와 heading 문자열 생성
    local coordString = string.format("vector3(%.2f, %.2f, %.2f), h: %.2f", coords.x, coords.y, coords.z, heading)
    
    -- F8 콘솔에 출력
    print("^2[SOM COORD] ^7" .. coordString)
    
    -- 화면에 알림 띄우기 (FiveM 기본 알림)
    BeginTextCommandThefeedPost("STRING")
    AddTextComponentSubstringPlayerName("좌표가 F8 콘솔에 출력되었습니다: " .. coordString)
    EndTextCommandThefeedPostTicker(false, true)
end, false)

-- 키보드 F1 단축키와 명령어 매핑
RegisterKeyMapping('getcoord', '현재 위치 좌표 따기', 'keyboard', 'f1')