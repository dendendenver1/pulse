local Config = {
    enabled = true,
    minInterval = 600000,
    maxInterval = 1200000,
}

local messages = {
    spam = {
        "CONGRATULATIONS! You've won $50,000! Call 555-SCAM now!",
        "Hot singles in your area want to meet you! Visit sketchy-dating.com",
        "Your car warranty is about to expire! Call now to extend!",
        "URGENT: Your bank account has been compromised. Call 555-FAKE immediately!",
        "You've been selected for a FREE vacation to the Bahamas! Click here now!",
        "Nigerian prince needs your help transferring $10 million. Serious inquiries only.",
        "FINAL NOTICE: Your internet will be disconnected in 24 hours unless you pay now!",
        "Lose 30 pounds in 30 days with this one weird trick doctors hate!"
    },
    business = {
        "Ammu-Nation: New shipment of firearms arrived! Visit us today for the best deals!",
        "Los Santos Customs: 20% off all vehicle modifications this week only!",
        "Cluckin' Bell: Try our new spicy chicken sandwich! Now available citywide!",
        "Dynasty8 Real Estate: Luxury apartments available in Vinewood Hills!",
        "Maze Bank: Apply for a business loan today! Low interest rates!",
        "LifeInvader: Connect with friends and share your criminal activities!",
        "Vanilla Unicorn: Grand reopening tonight! VIP packages available!",
        "24/7 Stores: Energy drinks 2 for 1 this weekend!"
    },
    news = {
        "BREAKING: Traffic jam on the Del Perro Freeway causes major delays",
        "Weather Alert: Sunny skies expected throughout Los Santos this week",
        "LSPD reports increase in street racing activities downtown",
        "Vinewood celebrity spotted at Bean Machine coffee shop",
        "New construction project announced for Mirror Park area",
        "Los Santos International Airport experiences minor delays",
        "Local food truck wins 'Best Tacos in the City' award",
        "Rockford Hills residents complain about noise from street performers"
    },
    flavor = {
        "Remember to stay hydrated in the Los Santos heat!",
        "Tip: Always check your mirrors before changing lanes",
        "Fun fact: Los Santos has over 100 different radio stations",
        "Did you know? The Vinewood sign was built in 1923",
        "Safety reminder: Always wear your seatbelt while driving",
        "Los Santos fact: The city covers over 100 square miles",
        "Reminder: Littering is punishable by fine in Los Santos",
        "Pro tip: Use the subway system to avoid traffic during rush hour"
    }
}

local function getRandomMessage()
    local categories = {"spam", "business", "news", "flavor"}
    local category = categories[math.random(#categories)]
    local categoryMessages = messages[category]
    return categoryMessages[math.random(#categoryMessages)]
end

local function showNotification(text)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(text)
    DrawNotification(false, false)
end

local function scheduleNextAd()
    if not Config.enabled then
        return
    end
    
    local interval = math.random(Config.minInterval, Config.maxInterval)
    
    SetTimeout(interval, function()
        if Config.enabled then
            local message = getRandomMessage()
            showNotification(message)
            scheduleNextAd()
        end
    end)
end

RegisterCommand("toggleads", function()
    Config.enabled = not Config.enabled
    
    if Config.enabled then
        showNotification("~g~Advertisement notifications enabled")
        scheduleNextAd()
    else
        showNotification("~r~Advertisement notifications disabled")
    end
end, false)

AddEventHandler("onClientResourceStart", function(resourceName)
    if GetCurrentResourceName() == resourceName then
        scheduleNextAd()
    end
end)
