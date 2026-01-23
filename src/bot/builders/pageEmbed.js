const { ActionRowBuilder, ButtonBuilder, ButtonStyle, ComponentType } = require('discord.js')

module.exports = async (interaction, pages, time = 30 * 1000) => {

    try {
        if (!interaction || !pages || (pages.length <= 1)) throw new Error('Invalid args for embed pages.')

            await interaction.deferReply()

            var index = 0

            const first = new ButtonBuilder()
                .setCustomId('first')
                .setEmoji('⏪')
                .setStyle(ButtonStyle.Primary)
                .setDisabled(true)

            const prev = new ButtonBuilder()
                .setCustomId('prev')
                .setEmoji('◀️')
                .setStyle(ButtonStyle.Primary)
                .setDisabled(true)

            const next = new ButtonBuilder()
                .setCustomId('next')
                .setEmoji('▶️')
                .setStyle(ButtonStyle.Primary)

            const last = new ButtonBuilder()
                .setCustomId('last')
                .setEmoji('⏩')
                .setStyle(ButtonStyle.Primary)

            
            const buttons = new ActionRowBuilder().addComponents([first, prev, next, last])

            const msg = await interaction.editReply({embeds: [pages[index]], components: [buttons], fetchReply: true})
            
            const collector = await msg.createMessageComponentCollector({
                ComponentType: ComponentType.Button,
                time
            })

            collector.on('collect', async i => {
                if(i.user.id !== interaction.user.id) return

                await i.deferUpdate()

                switch(i.customId){
                    case 'first':
                        index = 0
                        break;

                    case 'prev':
                        index = Math.max(0, index - 1)
                        break;

                    case 'next':
                        index = Math.min(pages.length - 1, index + 1)
                        break;
                    
                    case 'last':
                        index = pages.length - 1
                        break;
                }

                var firstPage = (index === 0)
                var lastPage = (index === pages.length - 1)

                first.setDisabled(firstPage)
                prev.setDisabled(firstPage)
                next.setDisabled(lastPage)
                last.setDisabled(lastPage)

                console.log("Button Pressed:", i.customId)
                await msg.edit({embeds: [pages[index]], components: [buttons]}).catch(err => {})

                collector.resetTimer()

            })

            collector.on('end', async () => {
                await msg.edit({embeds: [pages[index]], components: []}).catch(err => {})
            })

            return msg
    } catch(e) {
        console.error(`There was an error in updating the page: ${e}`)
    }



}