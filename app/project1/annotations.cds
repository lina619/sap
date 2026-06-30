using EmployeeService as service from '../../srv/employee-service';
// annotate service.Employees with @(
//     UI.FieldGroup #GeneratedGroup : {
//         $Type : 'UI.FieldGroupType',
//         Data : [
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'ID',
//                 Value : ID,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'name',
//                 Value : name,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'age',
//                 Value : age,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'department_ID',
//                 Value : department_ID,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'email',
//                 Value : email,
//             },
//         ],
//     },
//     UI.Facets : [
//         {
//             $Type : 'UI.ReferenceFacet',
//             ID : 'GeneratedFacet1',
//             Label : 'General Information',
//             Target : '@UI.FieldGroup#GeneratedGroup',
//         },
//     ],
//     UI.LineItem : [
//         {
//             $Type : 'UI.DataField',
//             Label : 'ID',
//             Value : ID,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'name',
//             Value : name,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'age',
//             Value : age,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'department_ID',
//             Value : department_ID,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'email',
//             Value : email,
//         },
//     ],
// );

// annotate service.Employees with {
//     department @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Departments',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : department_ID,
//                 ValueListProperty : 'ID',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'name',
//             },
//         ],
//     }
// };

// // using EmployeeService as service from '../../srv/employee-service';

// // annotate service.Employees with @(

// //     UI.LineItem: [
// //         { Value: ID },
// //         { Value: name },
// //         { Value: age },
// //         { Value: department_ID },
// //         { Value: email }
// //     ],

// //     UI.SelectionFields: [
// //         name,
// //         email,
// //         department_ID
// //     ]

// // );

// // annotate service.Employees with {
// //     department @Common.ValueList: {
// //         $Type : 'Common.ValueListType',
// //         CollectionPath : 'Departments',
// //         Parameters : [
// //             {
// //                 $Type : 'Common.ValueListParameterInOut',
// //                 LocalDataProperty : department_ID,
// //                 ValueListProperty : 'ID'
// //             },
// //             {
// //                 $Type : 'Common.ValueListParameterDisplayOnly',
// //                 ValueListProperty : 'name'
// //             }
// //         ]
// //     }
// // };


annotate service.Employees with @(

    UI.LineItem: [
        { Value: ID },
        { Value: name },
        { Value: age },
        { Value: department_ID },
        { Value: email }
    ],
    

    UI.SelectionFields: [
        name,
        email,
        department_ID
    ],

    UI.Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            ID: 'General',
            Label: 'General Info',
            Target: '@UI.FieldGroup#Main'
        }
    ],

    UI.FieldGroup #Main: {
        Data: [
            { Value: ID },
            { Value: name },
            { Value: age },
            { Value: email }
        ]
    }

);