const fs = require('node:fs');
const path = require('node:path');
const { Client, Collection, GatewayIntentBits } = require('discord.js');
const { token } = require('./config.json');

// const WebSocket = require('ws')

const client = new Client({ 
	intents: [
		GatewayIntentBits.Guilds,
		GatewayIntentBits.GuildMessages,
		GatewayIntentBits.MessageContent,
		GatewayIntentBits.GuildMessageReactions,
		GatewayIntentBits.DirectMessages 
	] });


/*
var socket;

try{
	socket = new WebSocket('ws://localhost:8081')
}catch(e){
	console.log("Couldn't create socket: ", e)
}
*/


client.commands = new Collection();
const foldersPath = path.join(__dirname, 'commands');
const commandFolders = fs.readdirSync(foldersPath);

for (const folder of commandFolders) {
	const commandsPath = path.join(foldersPath, folder);
	const commandFiles = fs.readdirSync(commandsPath).filter((file) => file.endsWith('.js'));
	for (const file of commandFiles) {
		const filePath = path.join(commandsPath, file);
		const command = require(filePath);
		if ('data' in command && 'execute' in command) {
			client.commands.set(command.data.name, command);
			console.log(`Set command ${command.data.name}.`)
		} else {
			console.log(`[WARNING] The command at ${filePath} is missing a required "data" or "execute" property.`);
		}
	}
}


const eventsPath = path.join(__dirname, 'events');
const eventFiles = fs.readdirSync(eventsPath).filter((file) => file.endsWith('.js'));

for (const file of eventFiles) {
	const filePath = path.join(eventsPath, file);
	const event = require(filePath);
	if (event.once) {
		client.once(event.name, (...args) => event.execute(...args));
	} else {
		client.on(event.name, (...args) => event.execute(...args));
	}
}

/*

var websocketEvents = new Map()

const webEventsPath = path.join(__dirname, 'web')
const webFiles = fs.readdirSync(webEventsPath).filter((file) => file.endsWith('.js'))

for (const file of webFiles) {
	const filePath = path.join(webEventsPath, file)
	const event = require(filePath)
	websocketEvents.set(event.name, event)
}




if(socket){


	socket.on("open", () => {
		try{
			console.log("Connected to WebSocket server.");
		}catch{
			console.log("Couldn't connect to websocket.")
		}
	});

	socket.on("message", async (data) => {
		try {
			const msg = JSON.parse(data)
			console.log(msg)
			const event = websocketEvents.get(msg["type"])
			console.log(event)

			if (!event) {
				return console.warn(`No WS handler for event: ${msg["type"]}`)
			}

			event.execute(client, msg["content"])
		} catch (error) {
			console.error("Error processing WS message:", error)
		}
	});
}

*/




client.login(token);
// client.destroy();
// 
// console.log("Bot reset?")