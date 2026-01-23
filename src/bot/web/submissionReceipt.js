const { EmbedBuilder } = require('discord.js')

module.exports = {
    name: "submissionReceipt",
    async execute(client, content) {
        try{
            const guild = await client.guilds.fetch(content['server-id'])
            const contestant = await guild.members.fetch(content['discord-id'])
            const submissions = content['submissions']

            let fields = []

            for(var sub of submissions){
                const field = {
                    name: `Judge: ${sub['judge']}`,
                    value: `[${sub['artist']} - ${sub['title']}](${sub['url']})`,
                    inline: false
                }
                fields.push(field)
            }

            console.log(contestant)

            const embed = new EmbedBuilder()
                .setAuthor({ name: "MD-BOT" })
                .setTitle("Submission Receipt")
                .setDescription(`Here are your submissions for ${content['season-name']} - Round ${content['round']}:`)
                .addFields(fields)
                .setColor("#00abf5")
                .setFooter({
                    text: "Example Footer",
                    iconURL: content['season-icon'],
                })
                .setTimestamp();

            await contestant.send({embeds: [embed]})

        }catch(e){
            console.log("Couldn't send receipt.", e)
        }
	}
}



