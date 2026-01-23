const { SlashCommandBuilder, EmbedBuilder } = require('discord.js');
const pool = require('../../db.js');
const { average, standard_deviation } = require('../../helper_functions.js')
const pageEmbed = require('../../builders/pageEmbed.js')

module.exports = {
	data: new SlashCommandBuilder()
    .setName('round-data')
    .setDescription('Gives round data given a Season ID, Round, and Group.')
    .addIntegerOption((option) => option.setName('season-id').setDescription(`The Season ID for the requested round`).setRequired(true))
    .addIntegerOption((option) => option.setName('round').setDescription(`The round number for the season.`).setRequired(true))
    .addIntegerOption((option) => option.setName('group').setDescription(`The group number for the round.`).setRequired(true))
    .addBooleanOption((option) => option.setName('condense').setDescription(`If true, list several contestants per page.`)),
	async execute(interaction) {

		const SeasonID = interaction.options.getInteger('season-id')
        const Round = interaction.options.getInteger('round')
        const Group = interaction.options.getInteger('group')
        const Condense = interaction.options.getBoolean('condense') ?? false


        const [roundData, judgeData, submissionData] = await Promise.all(
            [
                pool.query(
                `SELECT title, description FROM ROUND
                WHERE season_id = ${SeasonID} AND round_number = ${Round};`),

                pool.query(
                `SELECT A.id AS judge_id, A.username AS username, B.judge_number AS judge_number
                        FROM USERS A, JUDGES B
                        WHERE A.id = B.id AND B.season_id = ${SeasonID} AND B.round = ${Round} AND B.md_group = ${Group}
                        ORDER BY judge_number;`),

                pool.query(
                `SELECT A.username AS username, A.id AS player_id, B.judge_id AS judge_id, B.title AS title, B.artist AS artist,
	                B.url AS url, B.review AS review, B.score AS score

                    FROM PLAYERS A, SUBMISSIONS B
                    WHERE A.id = B.contestant_id AND B.season_id = ${SeasonID} AND B.round = ${Round} AND B.md_group = ${Group};`)    
            ])


        var judge_order = {}
        for(var judge of judgeData.rows)
            judge_order[judge['judge_id']] = judge['judge_number']

        
        var subs_dict = {} // key = player_id

        for(var sub of submissionData.rows){
            if(!(sub['player_id'] in subs_dict))
                 subs_dict[sub['player_id']] = [sub]
            else subs_dict[sub['player_id']].push(sub)
        }


        var subs_sorted = Object.values(subs_dict)
        subs_sorted.sort((a, b) => {
            const a_average = average(a)
            const b_average = average(b)

            if(a_average != b_average) return b_average - a_average
            return standard_deviation(a) - standard_deviation(b)
        })

        // sort every submission array by judge number
        for(var sub of subs_sorted)
            sub.sort( (a, b) => judge_order[a['judge_id']] - judge_order[b['judge_id']])


        var pages = []
        var initialFields = []
        var numPages = Math.min(subs_sorted.length + 1, 50)

        for(var i = 0; i < judgeData.rows.length; i++){
            var judge_average = subs_sorted.reduce( (acc, curr) => acc + Number(curr[i]["score"]), 0) / subs_sorted.length

            const field = {
                name: `Judge: ${judgeData.rows[i]['username']}`,
                value: `Average: ${judge_average}`,
                inline: false
            }

            initialFields.push(field)
        }

        pages.push(new EmbedBuilder()
                .setAuthor({ name: "MD-BOT" })
                .setTitle(`Round ${Round}: ${roundData.rows[0]["title"]}`)
                .setDescription(`${roundData.rows[0]["description"]}`)
                .addFields(initialFields)
                .setColor("#00abf5")
                .setFooter({
                    text: `Page 1/${numPages}`
                })
                .setTimestamp())
        

        for(var i = 0; i < numPages - 1; i++){
            const desc = `**${i + 1}: ${subs_sorted[i][0]["nickname"]} (${average(subs_sorted[i])})**`

            var judgeFields = []

            for(var j = 0; j < judgeData.rows.length; j++){

                judgeFields.push({
                    name: "** **",
                    value: `**${judgeData.rows[j]["nickname"]}: **`,
                    inline: true
                })

                judgeFields.push({
                    name: "** **",
                    value: `**[${subs_sorted[i][j]['artist']} - ${subs_sorted[i][j]['title']}](${subs_sorted[i][j]['url']})**`,
                    inline: true
                })

                judgeFields.push({
                    name: "** **",
                    value: `**${subs_sorted[i][j]["score"]}**`,
                    inline: true
                })

                judgeFields.push({
                    name: `** **`,
                    value: subs_sorted[i][j]["review"],
                    inline: false
                })

            }

            pages.push(new EmbedBuilder()
                .setAuthor({ name: "MD-BOT" })
                //.setTitle(`Round ${Round}: ${roundData.rows[0]["title"]}`)
                .setDescription(desc)
                .addFields(judgeFields)
                .setColor("#00abf5")
                .setFooter({
                    text: `Page ${i + 2}/${numPages}`
                })
                .setTimestamp())

        }

        //console.log(`Interaction: ${interaction}\n Pages: ${numPages}`)

        console.log(subs_sorted)

		await pageEmbed(interaction, pages);

	},
};