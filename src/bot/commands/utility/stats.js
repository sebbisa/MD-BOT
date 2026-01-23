const { SlashCommandBuilder } = require('discord.js');
const pool = require('../../db.js');

module.exports = {
	data: new SlashCommandBuilder()
    .setName('stats')
    .setDescription('Gives stats for the given season ID.')
    .addIntegerOption((option) => option.setName('season-id').setDescription(`The required season ID.`).setRequired(true)),
	async execute(interaction) {

		const SeasonID = interaction.options.getInteger('season-id');

        var query = `
            SELECT A.username AS username, AVG(B.score) as average_score, STDDEV_POP(B.score) AS standard_dev, MAX(B.round) AS highest_round 
                FROM USERS A, SUBMISSIONS B
                WHERE A.id = B.id AND B.season_id = ${SeasonID}
                GROUP BY A.id
                ORDER BY highest_round DESC, average_score DESC, standard_dev DESC;`

        const data = await pool.query(query)

        if(data.rows.length == 0){
            await interaction.reply({ 
                content: "Invalid season ID.", 
                ephemeral: true 
            })

            return
        }

        var msgContent = "";
        console.log(JSON.stringify(data.rows))

        var place = 1;
        for(var contestant of data.rows){
            msgContent += `${place}: ${contestant["username"]}\n\tAverage: ${contestant["average_score"]}\n\tStandard Deviation: ${contestant["standard_dev"]}\n\n`
            place++;
        }

		await interaction.reply(msgContent);
	},
};