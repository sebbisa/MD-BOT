const { SlashCommandBuilder } = require('discord.js');
const pool = require('../../db.js');

module.exports = {
	data: new SlashCommandBuilder()
    .setName('player-data')
    .setDescription('Gives contestant data given Player ID.')
    .addIntegerOption((option) => option.setName('player-id').setDescription(`The contestant's Player ID.`).setRequired(true))
    .addIntegerOption((option) => option.setName('season-id').setDescription(`Restrict data for the given season`)),
	async execute(interaction) {

        const PlayerID = interaction.options.getInteger('player-id');
		const SeasonID = interaction.options.getInteger('season-id') ?? -1;

        var query = `
            SELECT A.username AS username, AVG(B.score) AS average_score, STDDEV_POP(B.score) AS std_dev
            FROM users A, submissions B
            WHERE A.id = B.contestant_id AND A.id = ${PlayerID} ${(SeasonID != -1) ? "AND B.Season_ID = " + SeasonID : ""}
			GROUP BY A.id;`

        const data = await pool.query(query)

        if(data.rows.length == 0){
            await interaction.reply({ 
                content: "Invalid player or season ID.", 
                ephemeral: true 
            })

            return
        }

		await interaction.reply(`Reading Contestant Data for user ${data.rows[0]["username"]}:\nAverage: ${data.rows[0]["average_score"]}\nStandard Deviation: ${data.rows[0]["std_dev"]}`);
	},
};