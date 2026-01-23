const { SlashCommandBuilder } = require('discord.js');
const pool = require('../../db.js');

module.exports = {
	data: new SlashCommandBuilder()
    .setName('reset-discord-id')
    .setDescription('Updates the Discord ID for a player. (ADMIN)')
    .addIntegerOption((option) => option.setName('player-id').setDescription(`The player ID to receive the change.`).setRequired(true))
    .addIntegerOption((option) => option.setName('discord-id').setDescription(`The Discord ID of the player's current Discord account.`).setRequired(true)),
	async execute(interaction) {

        /*

        const PlayerID = interaction.options.getInteger('player-id');
        const DiscordID = interaction.options.getInteger('discord-id');

        // @todo
        // query award roles for old discord id
        // query contestant status for old discord id
        // update every entry such that old id => new id

        var query = `
            UPDATE CONTESTANTS SET id = ${DiscordID} 
            WHERE Player_ID = ${PlayerID};`

        const _ = await pool.query(query);

        */

		await interaction.reply(`Successfully updated Discord ID for player ${PlayerID}.`);
	},
};