import { LightningElement, wire } from 'lwc';
import getRecentCases from '@salesforce/apex/VoltCareServiceController.getRecentCases';

export default class VoltCareCaseList extends LightningElement {

    @wire(getRecentCases)
    cases;

}