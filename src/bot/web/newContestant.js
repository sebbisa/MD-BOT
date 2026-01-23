

module.exports = {
    name: "newContestant",
    async execute(client, content) {
        try{
            const guild = await client.guilds.fetch(content['server-id'])

            // console.log(guild)

            const contestant = await guild.members.fetch(content['discord-id'])

            // console.log(contestant)

            const role =  await guild.roles.fetch(content['contestant-role-id'])

            // console.log(role)
            
            await contestant.roles.add(role)
            await contestant.send(`You are now competing in ${content['season-name']}. Good luck!`)

        }catch(e){
            console.log("Couldn't add new contestant.", e)
        }
	}
}