

module.exports = {
    name: "eliminateContestants",
    async execute(client, content) {
        try{
            const guild = await client.guilds.fetch(content['server-id'])
            const [ role_contestant, role_eliminated ] = await Promise.all([
                guild.roles.fetch(content['contestant-role-id']),
                guild.roles.fetch(content['eliminated-role-id'])
            ])
            
            var contestants = content['contestants']

            await ( async () => {
                for(var eliminated of contestants){
                    const member = await guild.members.fetch(eliminated)
                    member.roles.remove(role_contestant)
                    member.roles.add(role_eliminated)
                    console.log(`Successfully eliminated user ${eliminated}!`)
                }
            })() 

            console.log(`Eliminations successful.`)

        }catch(e){
            console.log("Couldn't eliminate contestants.", e)
        }
	}
}


