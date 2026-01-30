import { LightningElement, track } from 'lwc';

export default class AssessmentApp extends LightningElement {
    
    currentStep = 1;
    currentQuestionIndex = 0;
    isDark = false;
    score = 0;

    @track userDetails = { name: '', email: '', domain: '' };

    // Questions Data
    @track questions = [
        {
            id: '1',
            question: 'Linux top command internally uses:',
            options: [
                { label: 'System calls', value: 'system' },
                { label: 'Kernel proc filesystem', value: 'proc' },
                { label: 'Page table walking', value: 'page' }
            ],
            selected: '',
            correctAnswer: 'proc' 
        },
        {
            id: '2',
            question: 'Which hashing technique avoids clustering?',
            options: [
                { label: 'Quadratic probing', value: 'quadratic' },
                { label: 'Linear probing', value: 'linear' },
                { label: 'Double Hashing', value: 'double' }
            ],
            selected: '',
            correctAnswer: 'quadratic'
        },
        {
            id: '3',
            question: 'What is the purpose of @track?',
            options: [
                { label: 'Public property', value: 'public' },
                { label: 'Reactive property', value: 'reactive' },
                { label: 'Read-only', value: 'read' }
            ],
            selected: '',
            correctAnswer: 'reactive'
        },
        {
            id: '4',
            question: 'Which ML technique reduces variance?',
            options: [
                { label: 'Bagging', value: 'bagging' },
                { label: 'Boosting', value: 'boosting' },
                { label: 'Dropout', value: 'dropout' }
            ],
            selected: '',
            correctAnswer: 'bagging'
        }
    ];

    get domainOptions() {
        return [
            { label: 'Salesforce', value: 'Salesforce' },
            { label: 'Java', value: 'Java' }
        ];
    }

    // --- LOGIC FOR GREEN BOXES ---
    get questionPalette() {
        return this.questions.map((q, index) => {
            // Base class
            let className = 'box';
            
            // If active question -> add 'active' class (Dark Green)
            if (index === this.currentQuestionIndex) {
                className += ' active';
            } 
            // If answered -> add 'answered' class (Light Green)
            else if (q.selected) {
                className += ' answered';
            }

            return {
                id: q.id,
                index: index,
                number: index + 1,
                cssClass: className
            };
        });
    }

    // --- GETTERS ---
    get isFormStep() { return this.currentStep === 1; }
    get isQuestionStep() { return this.currentStep === 2; }
    get isSuccessStep() { return this.currentStep === 3; }
    get currentQuestion() { return this.questions[this.currentQuestionIndex]; }
    get currentQuestionNumber() { return this.currentQuestionIndex + 1; }
    get totalQuestions() { return this.questions.length; }
    get isFirstQuestion() { return this.currentQuestionIndex === 0; }
    get isLastQuestion() { return this.currentQuestionIndex === this.questions.length - 1; }
    
    get themeClass() { return this.isDark ? 'app-container dark-mode' : 'app-container'; }
    get themeIcon() { return this.isDark ? 'utility:light_bulb' : 'utility:moon'; }

    // --- FUNCTIONS ---
    handleInputChange(event) {
        const field = event.target.dataset.id;
        this.userDetails[field] = event.target.value;
    }

    startAssessment() {
        if(this.userDetails.name){
             this.currentStep = 2;
        } else {
            alert('Please enter your name');
        }
    }

    selectAnswer(event) {
        this.questions[this.currentQuestionIndex].selected = event.detail.value;
    }

    jumpToQuestion(event) {
        this.currentQuestionIndex = Number(event.target.dataset.index);
    }

    next() {
        if (this.currentQuestionIndex < this.questions.length - 1) this.currentQuestionIndex++;
    }

    prev() {
        if (this.currentQuestionIndex > 0) this.currentQuestionIndex--;
    }

    submit() {
        let correct = 0;
        this.questions.forEach(q => {
            if (q.selected === q.correctAnswer) correct++;
        });
        this.score = correct;
        this.currentStep = 3;
    }

    toggleTheme() {
        this.isDark = !this.isDark;
    }

    restart() {
        this.currentStep = 1;
        this.currentQuestionIndex = 0;
        this.score = 0;
        this.questions.forEach(q => q.selected = '');
    }
}