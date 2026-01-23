const { SlashCommandBuilder } = require('discord.js');
const pool = require('../../db.js');

module.exports = {
	data: new SlashCommandBuilder()
    .setName('judge-data')
    .setDescription('Gives judge data given Player ID.')
    .addIntegerOption((option) => option.setName('player-id').setDescription(`The Judge's Player ID.`).setRequired(true))
    .addIntegerOption((option) => option.setName('season-id').setDescription(`Restrict data for the given season`)),
	async execute(interaction) {

        try{

            const PlayerID = interaction.options.getInteger('player-id');
            const SeasonID = interaction.options.getInteger('season-id') ?? -1;

            var query = `
                SELECT A.username AS username, AVG(B.score) AS average_score, STDDEV_POP(B.score) AS std_dev
                FROM USERS A, SUBMISSIONS B
                WHERE A.id = B.Judge_ID AND A.id = ${PlayerID} ${(SeasonID != -1) ? "AND B.season_id = " + SeasonID : ""}
                GROUP BY A.id;`

            const data = await pool.query(query)

            console.log(JSON.stringify(data.rows))

            if(data.rows.length == 0){
                await interaction.reply({ 
                    content: "Invalid player or season ID.", 
                    ephemeral: true 
                })
                
                return
            }

            await interaction.reply(`Reading Judge Data for user ${data.rows[0]["nickname"]}:\nAverage: ${data.rows[0]["average_score"]}\nStandard Deviation: ${data.rows[0]["std_dev"]}`);

        } catch(error){
            console.log("Could not fetch judge data.", error)
        }
	},
};