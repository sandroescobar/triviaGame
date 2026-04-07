# Project 5 - Trivia Game

Submitted by: **Sandro Escobar**

This app is a trivia quiz game built with SwiftUI and the Open Trivia Database API. Users can choose quiz settings, answer trivia questions, and see their final score after submitting.

Time spent: **X** hours spent in total

## Required Features

The following **required** functionality is completed:

- [x] App launches to an options screen
- [x] User can choose number of questions
- [x] User can choose difficulty of questions
- [ ] User can choose category of questions
- [ ] User can choose type of questions (Multiple Choice or True/False)
- [x] User can tap a button to start the trivia game
- [x] Questions and answers are displayed in an interactive quiz view
- [x] Selected choices are marked when the user taps an answer
- [x] App fetches trivia questions using a REST API
- [x] JSON data is parsed into Swift data models using `Codable`
- [x] User can submit answers and is presented with a score

## Stretch Features

The following **stretch** features are implemented:

- [x] Custom card-style UI for question display
- [ ] Correct/incorrect answers shown after submission
- [ ] Timer with auto-submit when time expires

## Video Walkthrough

Here is a walkthrough of the app:

[Video Walkthrough](https://www.loom.com/share/c6da115cfca34f7d9fa10da1705f4a9a)

## Notes

Some challenges I ran into while building the app:

- Fixing duplicate files and target membership issues in Xcode
- Passing selected options like difficulty through the views, view model, and API service
- Cleaning up the UI to make the trivia game look more polished and easier to use

## License

    Copyright 2026 Sandro Escobar

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
