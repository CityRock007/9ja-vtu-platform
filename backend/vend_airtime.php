<?php
header("Content-Type: application/json");

// Input: user_id, amount, phone, network_id
$data = json_decode(file_get_contents("php://input"));

if (!empty($data->user_id) && !empty($data->amount) && !empty($data->phone)) {
    
    // 1. Check if user has enough wallet balance
    // (Database connection logic here...)
    
    $user_balance = 5000; // Example balance fetched from DB
    
    if ($user_balance >= $data->amount) {
        
        // 2. Call the VTU Provider API
        $vtu_provider_url = "https://api.vtuprovider.com/v1/airtime";
        $payload = [
            "network" => $data->network_id,
            "amount" => $data->amount,
            "mobile_number" => $data->phone,
            "airtime_type" => "share_and_sell"
        ];

        // API Call via CURL
        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $vtu_provider_url);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($payload));
        curl_setopt($ch, CURLOPT_HTTPHEADER, ["Authorization: Token YOUR_VTU_API_KEY"]);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        
        $result = curl_exec($ch);
        $response = json_decode($result, true);
        curl_close($ch);

        if ($response['status'] == 'success') {
            // 3. Deduct money from user wallet in DB
            // 4. Record transaction as 'success'
            echo json_encode(["status" => "success", "message" => "Vending successful"]);
        } else {
            echo json_encode(["status" => "error", "message" => "Vending failed at provider"]);
        }
    } else {
        echo json_encode(["status" => "error", "message" => "Insufficient wallet balance"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "Missing parameters"]);
}
?>
