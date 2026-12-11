# lao_mobprog

# Lao, Mavric Vincent R.

# 2024-1006230

# INF-241

# To start emulator

cd C:\Users\NU\Desktop\lao_mobprogAY2627\lao_mobprog
create medium phone emulator
flutter run

# Lab Activity 0

The primary challenge that I encountered during this activity is my current environment. I live in a condominium unit with no installed wi-fi network. I rely solely on mobile data which is spotty due to enclosed nature of my unit. During installation proper, it had shown to me that I was lacking an Android SDK license to remedy this I used android studio’s SDK tools section to download the necessary command line tools after which I ran “flutter doctor – android-licenses”. Another problem appeared upon the creation of a flutter emulator: There were no suitable Android AVD system images available. I installed what was required. Along the way it came to me that “flutter doctor -v” helps identify problems. Another issue regarding starting the emulator was that I had to run the device in android studio before I run it on VSC.

# Lab Activity 1

A placeholder is used in the event that an image is not present which is what makes it dynamic, integration is done by referring to a URL that contains the address to an image.

# Lab Activity 2

I'm personally not sure about "efficiently" but by standardizing what each post should contain and how it should be presented it increases consistency ensuring the order at which items are written doesn't matter within newsfeed_screen because newsfeed_card handles the presentation, formatting them correctly. The same principle can be said for the notifications. Enhancement 1 was done alongside side the "efficiency" point, Enhancement 2 was done by creating a constant String that holds the app title, allowing it to be changed universally by editing only 1 field. I also did Enhancement 4 by just writing down what the antonyms of "Face" and "Book" are into a title. I had trouble actually noticing any of my changes no matter how often I closed and restarted the emulator, I don't really understand much of what was wrong, but after directing the terminal to run in lao_mobprog instead of lao_mobprogAY2627, I was able to open an android emulator and then do flutter run -d emulator-5554 which allowed me to work on the activity because I only needed to shift+r to restart the emulator and witness my changes without going through the trouble I went through previously. Not much else went wrong for activity 2, cursed events only really plagued me back in activity 1, but nevertheless fixing what went wrong still took much of my time. Enhancement 3, it was done by keeping tab definitions within a list in home_screen and then adding an item. Enhancement 5, I just referred to the link within the activity guide and chose the 3rd palette. Admittedly, I applied it very poorly, but it works and I did it. Also sir, I know you read these things and I've overheard you talking about how you want us to talk normally and stuff without AI rewriting our words, I swear to you this is actually how I write things down. Also I'll admit I do not comment my code much, I'll try working on that in the future.

# Lab Activity 3

I had to delete a bunch of stuff that was there before because of my own messiness and it took a lot of time to untangle but everything should be good now I think? I also had to do everything all over again on my desktop back in the province and it further complicated everything, it is 2:57 AM as of the time of this writing. As for the integration it was just done by imports and reusing stuff. Since now newsfeedscreen and the like are updated to be something like postcard, it was more sensible to use their formats and imports them. But to sum it all up, it was just imports and a whole lot of time wasted getting everything back together.

# Lab Activity 4

namedRoutes kind of work like for portions of the app where interacting with it pulls up content depend on where you tapped/came from. Navigation works in a way where it pulls data from where you're from, kind of like the detail screen. The file for the detail screen actually doesn't hold any data, it just formats it while taking the data from the post that was interacted with. A construction passes data upon creation and can be used immediately, but an argument is different where it has to be specified on what it is after passing it. 