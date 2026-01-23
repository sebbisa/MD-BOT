const { Events } = require('discord.js');
module.exports = {
    name: Events.MessageCreate,
    execute(message) {
        
        if(message.author.bot) return
        console.log("Message created! ")

        const content = message.content;
	    const edenharley = /edenharley/i
	    if(edenharley.test(content))
		    message.channel.send("#teamkanochi")

        console.log(content)
    },
};
