const { SlashCommandBuilder } = require('discord.js');
const pool = require('../../db.js');

module.exports = {
	data: new SlashCommandBuilder()
    .setName('extension-hours')
    .setDescription('Updates extension hours for a contestant. (STAFF)')
    .addIntegerOption((option) => option.setName('season-id').setDescription(`The season ID of the season you are staffing.`).setRequired(true))
    .addIntegerOption((option) => option.setName('player-id').setDescription(`The player ID of the person requesting extension hours.`).setRequired(true))
    .addIntegerOption((option) => option.setName('hours').setDescription(`The number of extension hours to give past the deadline.`).setRequired(true)),
	async execute(interaction) {

		const SeasonID = interaction.options.getInteger('season-id');
        const PlayerID = interaction.options.getInteger('player-id');
        const Hours = interaction.options.getInteger('hours');

        /* 
            @todo: Ensure person setting extension hours has permissions to do so.
        */

        var query = `
            UPDATE CONTESTANTS SET extension_hours = ${Hours} 
            WHERE season_id = ${SeasonID} AND id = ${PlayerID};`

        const _ = await pool.query(query);

		await interaction.reply(`Successfully updated extension hours.`);
	},
};