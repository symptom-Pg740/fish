function fake_laravel_logs
    # Colors for log levels
    set -l colors
    set colors[1] (set_color white)      # INFO
    set colors[2] (set_color cyan)       # DEBUG
    set colors[3] (set_color yellow)     # WARNING
    set colors[4] (set_color red)        # ERROR
    set colors[5] (set_color magenta)    # NOTICE
    set colors[6] (set_color green)      # PROCESSING
    
    # Sample data for randomization
    set -l users "john.doe" "alice.smith" "bob.wilson" "charlie.brown" "diana.prince" "edward.olsen" "fiona.green" "george.martin"
    set -l ips "192.168.1." "10.0.0." "172.16.23." "203.0.113." "198.51.100."
    set -l products "MacBook Pro M3" "Wireless Earbuds" "Gaming Chair" "4K Monitor" "Mechanical Keyboard" "Smart Watch" "USB-C Hub" "Ergonomic Mouse" "Noise Cancelling Headphones" "Webcam 4K"
    set -l categories "electronics" "home-office" "audio" "computers" "accessories" "furniture"
    set -l payment_methods "stripe" "paypal" "apple_pay" "google_pay" "credit_card"
    set -l countries "US" "UK" "DE" "FR" "CA" "AU" "JP" "SG"
    set -l user_agents "Mozilla/5.0 (Macintosh)" "Mozilla/5.0 (Windows NT 10.0)" "Mozilla/5.0 (iPhone)" "Mozilla/5.0 (Android)" "curl/7.68.0"
    
    # API endpoints
    set -l endpoints "/api/v1/products/" "/api/v1/checkout/" "/api/v1/cart/" "/api/v1/orders/" "/api/v1/users/" "/api/v1/inventory/" "/api/v1/payment/" "/api/v1/shipping/"
    
    # Laravel-specific messages
    set -l laravel_messages
    set laravel_messages[1] "Route matched"
    set laravel_messages[2] "Controller action"
    set laravel_messages[3] "Middleware executed"
    set laravel_messages[4] "Query executed"
    set laravel_messages[5] "Queue processed"
    set laravel_messages[6] "Cache hit/miss"
    set laravel_messages[7] "Session started"
    set laravel_messages[8] "Event dispatched"
    set laravel_messages[9] "Mail sent"
    set laravel_messages[10] "Job processed"
    
    # E-commerce specific messages
    set -l ecom_messages
    set ecom_messages[1] "Inventory updated"
    set ecom_messages[2] "Order status changed"
    set ecom_messages[3] "Payment processed"
    set ecom_messages[4] "Shipping label generated"
    set ecom_messages[5] "Stock level checked"
    set ecom_messages[6] "Discount applied"
    set ecom_messages[7] "Cart updated"
    set ecom_messages[8] "Wishlist modified"
    set ecom_messages[9] "Review submitted"
    set ecom_messages[10] "Notification sent"
    
    echo (set_color brwhite)"Starting fake Laravel e-commerce server logs..."(set_color normal)
    echo ""
    
    while true
        # Random log level
        set -l levels INFO DEBUG WARNING ERROR NOTICE PROCESSING
        set -l level_index (random 1 (count $levels))
        set -l level $levels[$level_index]
        
        # Generate timestamp
        set -l timestamp (date "+%Y-%m-%d %H:%M:%S")
        
        # Random IP address
        set -l ip_prefix $ips[(random 1 (count $ips))]
        set -l ip "$ip_prefix"(random 1 254)
        
        # Random user
        set -l user $users[(random 1 (count $users))]
        
        # Random endpoint with ID
        set -l endpoint $endpoints[(random 1 (count $endpoints))]
        set -l endpoint_id (random 1000 9999)
        set -l full_endpoint "$endpoint$endpoint_id"
        
        # Random product and category
        set -l product $products[(random 1 (count $products))]
        set -l category $categories[(random 1 (count $categories))]
        
        # Random status codes
        set -l status_codes 200 201 204 400 401 403 404 422 429 500 502 503
        set -l status $status_codes[(random 1 (count $status_codes))]
        
        # Random response time (1-5000ms)
        set -l response_time (random 1 5000)
        
        # Random user agent
        set -l user_agent $user_agents[(random 1 (count $user_agents))]
        
        # Random country
        set -l country $countries[(random 1 (count $countries))]
        
        # Random payment method
        set -l payment $payment_methods[(random 1 (count $payment_methods))]
        
        # Build the log message with different formats based on level
        switch $level
            case "INFO"
                # 50% chance for Laravel message, 50% for e-commerce
                if test (random 1 10) -le 5
                    set message "$laravel_messages[(random 1 (count $laravel_messages))] - $full_endpoint"
                else
                    set message "$ecom_messages[(random 1 (count $ecom_messages))] for product ID: $endpoint_id"
                end
                set log "[$timestamp] $level: $message"
                echo $colors[1]$log(set_color normal)
                
            case "DEBUG"
                set message "SQL query executed: SELECT * FROM products WHERE id = $endpoint_id AND status = 'active'"
                set log "[$timestamp] $level: $message"
                echo $colors[2]$log(set_color normal)
                
            case "WARNING"
                set message "Low stock alert: $product (ID: $endpoint_id) has only "(random 1 10)" items remaining"
                set log "[$timestamp] $level: $message"
                echo $colors[3]$log(set_color normal)
                
            case "ERROR"
                set -l error_types "Payment failed" "Inventory sync error" "API rate limit exceeded" "Database connection issue" "External service timeout"
                set -l error_type $error_types[(random 1 (count $error_types))]
                set message "$error_type | User: $user | Endpoint: $full_endpoint | Payment: $payment"
                set log "[$timestamp] $level: $message"
                echo $colors[4]$log(set_color normal)
                
            case "NOTICE"
                set message "Order #ORD-"(date "+%Y%m%d")"-"(random 1000 9999)" completed successfully | Amount: $"(printf "%.2f" (math "(random 100 5000) / 100"))" | Method: $payment"
                set log "[$timestamp] $level: $message"
                echo $colors[5]$log(set_color normal)
                
            case "PROCESSING"
                set message "Background job: ProcessOrderJob for user $user | Items: "(random 1 8)" | Total: $"(printf "%.2f" (math "(random 5000 20000) / 100"))" | Country: $country"
                set log "[$timestamp] $level: $message"
                echo $colors[6]$log(set_color normal)
        end
        
        # Occasionally add access logs (looks more authentic)
        if test (random 1 10) -le 3
            set -l method GET POST PUT PATCH DELETE
            set -l method $method[(random 1 (count $method))]
            set access_log "$ip - $user [$timestamp] \"$method $full_endpoint HTTP/1.1\" $status $response_time \"-\" \"$user_agent\""
            echo (set_color brblack)$access_log(set_color normal)
        end
        
        # Random delay between 0.1 and 2 seconds
        sleep (math "0.1 + (random 0 190) / 100")
    end
end