# Fight Monster 
 This is a simple mini-game.

### screenshot
<img width="1258" height="722" alt="Screenshot 2026-12-10 234233" src="https://github.com/user-attachments/assets/1bc57534-62d6-4764-88c6-471b93e6fc33" />



## First, the challenges I faced:
### This was the first game I ever created using Godot. It was quite difficult because I didn’t know the names of the tools or how to use them, but I managed to learn.

## Second, the game’s concept:
### A samurai living in a luxurious house is suddenly invaded by zombies and goblins. He must defend both his home and himself—and he succeeds.

#### screenshot
<img width="1545" height="566" alt="Screenshot 2026-12-10 234319" src="https://github.com/user-attachments/assets/d8dec052-43c0-4cf3-a8b0-3e278975eb18" />
<img width="1157" height="507" alt="Screenshot 2026-12-10 234120" src="https://github.com/user-attachments/assets/ec9a8629-25db-44c5-a21b-e22c6bf1060c" />
<img width="1423" height="608" alt="Screenshot 2026-12-10 234001" src="https://github.com/user-attachments/assets/1937ea1b-ac2d-463e-841c-73e5c22d829e" />




## Third, how I built the game:
### AI was a huge help. Since I knew nothing about Godot, the AI ​​guided me, explained what to do, and assisted me in writing code (without just handing me the finished product). I started by building the map, then the samurai, and finally the monsters. The map was the most exhausting part; I had to set up collision shapes for the entire environment, configure the floors to prevent the player from passing through them, and create additional collision shapes—adjusting both the environment and the player character—to allow for features like stairs or elevators. It was very demanding.

## Fourth, how I used AI:
### It helped me learn the names and functions of various tools and provided creative ideas—for instance, suggesting that the player should climb stairs rather than simply teleporting. Furthermore, since I didn’t know much about coding, the AI ​​guided me through the necessary steps to achieve specific mechanics. For example, when I wanted to switch to a different scene upon pressing a button, the AI ​​helped me implement it, explained how it worked, and ensured I actually learned the process so I could do it myself in the future.

## Fourth, regarding controls:
### movement is handled via the arrow keys, and attacking is mapped to three different keys—B, V, and the spacebar. Also, please note that when selecting a level, there is a slight delay; the game does not launch immediately—it takes about 5 seconds to load. I haven't been able to resolve this issue, and I apologize for the delay in providing the 'README' file. As I mentioned previously, this is the first game I have ever uploaded to 'Hack Club'.

## Fifth: How to download and modify the game.
### You can download the game from GitHub, then open the Godot engine, locate the folder where you saved the game, and select it; it will open easily. To modify the main character, note that I have set up each element as a separate scene—for instance, the first level is its own scene containing its respective characters, and the same applies to the second level. Every character—whether the protagonist or the monsters—has its own dedicated scene, making it simple to make edits; any changes you apply will automatically update in the original scene. I’ve implemented a clever approach: the main character’s health bar is placed within the level scene rather than inside the character scene itself, which makes it easier to adjust. Conversely, for the monsters, I’ve included the health bar directly within their own scenes—this is much more efficient than having to manually add a health bar to each individual character from scratch. If anything is unclear, feel free to reach out to me on Slack; my name is Mohannad Mohamed Mortada.
