local Config = {
    enabled = true,
    minInterval = 600000,
    maxInterval = 1200000,
}

local messages = {
    spam = {
        {text = "CONGRATULATIONS! You've won $50,000! Call 555-SCAM now!", sender = "CHAR_BLOCKED", subject = "WINNER!"},
        {text = "Hot singles in your area want to meet you! Visit sketchy-dating.com", sender = "CHAR_SOCIAL_CLUB", subject = "Hot Singles"},
        {text = "Your car warranty is about to expire! Call now to extend!", sender = "CHAR_CARSITE", subject = "Car Warranty"},
        {text = "URGENT: Your bank account has been compromised. Call 555-FAKE immediately!", sender = "CHAR_BANK_MAZE", subject = "URGENT"},
        {text = "You've been selected for a FREE vacation to the Bahamas! Click here now!", sender = "CHAR_LIFEINVADER", subject = "FREE Vacation"},
        {text = "Nigerian prince needs your help transferring $10 million. Serious inquiries only.", sender = "CHAR_DEFAULT", subject = "Business Opportunity"},
        {text = "FINAL NOTICE: Your internet will be disconnected in 24 hours unless you pay now!", sender = "CHAR_LIFEINVADER", subject = "FINAL NOTICE"},
        {text = "Lose 30 pounds in 30 days with this one weird trick doctors hate!", sender = "CHAR_DR_FRIEDLANDER", subject = "Weight Loss"}
    },
    business = {
        {text = "Ammu-Nation: New shipment of firearms arrived! Visit us today for the best deals!", sender = "CHAR_AMMUNATION", subject = "New Stock"},
        {text = "Los Santos Customs: 20% off all vehicle modifications this week only!", sender = "CHAR_LS_CUSTOMS", subject = "20% OFF Sale"},
        {text = "Cluckin' Bell: Try our new spicy chicken sandwich! Now available citywide!", sender = "CHAR_RESTAURANT", subject = "New Menu Item"},
        {text = "Dynasty8 Real Estate: Luxury apartments available in Vinewood Hills!", sender = "CHAR_PROPERTY_ARMS_TRAFFICKING", subject = "Luxury Homes"},
        {text = "Maze Bank: Apply for a business loan today! Low interest rates!", sender = "CHAR_BANK_MAZE", subject = "Business Loans"},
        {text = "LifeInvader: Connect with friends and share your criminal activities!", sender = "CHAR_LIFEINVADER", subject = "Stay Connected"},
        {text = "Vanilla Unicorn: Grand reopening tonight! VIP packages available!", sender = "CHAR_STRIPPER_CHEETAH", subject = "Grand Reopening"},
        {text = "24/7 Stores: Energy drinks 2 for 1 this weekend!", sender = "CHAR_24_7", subject = "Weekend Special"}
    },
    news = {
        {text = "BREAKING: Traffic jam on the Del Perro Freeway causes major delays", sender = "CHAR_LIFEINVADER", subject = "Traffic Alert"},
        {text = "Weather Alert: Sunny skies expected throughout Los Santos this week", sender = "CHAR_LIFEINVADER", subject = "Weather Update"},
        {text = "LSPD reports increase in street racing activities downtown", sender = "CHAR_COP", subject = "LSPD Alert"},
        {text = "Vinewood celebrity spotted at Bean Machine coffee shop", sender = "CHAR_LIFEINVADER", subject = "Celebrity Sighting"},
        {text = "New construction project announced for Mirror Park area", sender = "CHAR_PROPERTY_ARMS_TRAFFICKING", subject = "Development News"},
        {text = "Los Santos International Airport experiences minor delays", sender = "CHAR_AIRPORT_TRANSPORT", subject = "Flight Delays"},
        {text = "Local food truck wins 'Best Tacos in the City' award", sender = "CHAR_RESTAURANT", subject = "Food News"},
        {text = "Rockford Hills residents complain about noise from street performers", sender = "CHAR_LIFEINVADER", subject = "Local News"}
    },
    flavor = {
        {text = "Remember to stay hydrated in the Los Santos heat!", sender = "CHAR_DR_FRIEDLANDER", subject = "Health Tip"},
        {text = "Tip: Always check your mirrors before changing lanes", sender = "CHAR_DRIVING_SCHOOL", subject = "Driving Tip"},
        {text = "Fun fact: Los Santos has over 100 different radio stations", sender = "CHAR_LIFEINVADER", subject = "Fun Fact"},
        {text = "Did you know? The Vinewood sign was built in 1923", sender = "CHAR_LIFEINVADER", subject = "Did You Know?"},
        {text = "Safety reminder: Always wear your seatbelt while driving", sender = "CHAR_COP", subject = "Safety Reminder"},
        {text = "Los Santos fact: The city covers over 100 square miles", sender = "CHAR_LIFEINVADER", subject = "City Facts"},
        {text = "Reminder: Littering is punishable by fine in Los Santos", sender = "CHAR_COP", subject = "Public Notice"},
        {text = "Pro tip: Use the subway system to avoid traffic during rush hour", sender = "CHAR_TAXI_DRIVER", subject = "Transport Tip"}
    }
}

local function getRandomMessage()
    local categories = {"spam", "business", "news", "flavor"}
    local category = categories[math.random(#categories)]
    local categoryMessages = messages[category]
    return categoryMessages[math.random(#categoryMessages)]
end

local function showNotification(messageData)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(messageData.text)
    SetNotificationMessage(messageData.sender, messageData.sender, false, 0, messageData.subject, "")
    DrawNotification(false, false)
end

local function scheduleNextAd()
    if not Config.enabled then
        return
    end
    
    local interval = math.random(Config.minInterval, Config.maxInterval)
    
    SetTimeout(interval, function()
        if Config.enabled then
            local messageData = getRandomMessage()
            showNotification(messageData)
            scheduleNextAd()
        end
    end)
end

RegisterCommand("toggleads", function()
    Config.enabled = not Config.enabled
    
    if Config.enabled then
        showNotification({text = "~g~Advertisement notifications enabled", sender = "CHAR_DEFAULT", subject = "Pulse System"})
        scheduleNextAd()
    else
        showNotification({text = "~r~Advertisement notifications disabled", sender = "CHAR_DEFAULT", subject = "Pulse System"})
    end
end, false)

AddEventHandler("onClientResourceStart", function(resourceName)
    if GetCurrentResourceName() == resourceName then
        scheduleNextAd()
    end
end)
