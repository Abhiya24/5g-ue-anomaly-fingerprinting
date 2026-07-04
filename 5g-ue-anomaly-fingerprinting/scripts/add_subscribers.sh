#!/bin/bash
set -e
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000700 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000700",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "3B871D1DD7140882A0887B5121B97665",
                    "op" : null,
                    "opc" : "A8EE9CF4F1F5F532DEB0E789A722987A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000701 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000701",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "88262C87D04CA09F447D10212B63202E",
                    "op" : null,
                    "opc" : "5AB396AB4D8D12193DF60BA929EBEA79",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000702 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000702",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "33ACBF627015F204BAF7F659FA8452D9",
                    "op" : null,
                    "opc" : "87260AE1793CD700160CE43A895D9E8F",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000703 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000703",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B030FCAFA3782D2C7AE1B90B74EE0C77",
                    "op" : null,
                    "opc" : "CF39D8361C3128DF380D79CB83C316BB",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000704 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000704",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "EA4F31CB685397EC0899C0DECD55B667",
                    "op" : null,
                    "opc" : "B333A34AEA791271706D1E611447A775",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000705 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000705",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4B5E3A352ACCD0B3D982A708922C8271",
                    "op" : null,
                    "opc" : "A67D37195DC92096C626DFA10DFD812F",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000706 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000706",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "63779B4B6390BD1C49FC9162A7FBBF0C",
                    "op" : null,
                    "opc" : "89E4AEFBB08CA1A7401344E85D3F1863",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000707 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000707",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E181A7065C0EBAEE4C4B01E7343C2A0B",
                    "op" : null,
                    "opc" : "C37195E1B848FFDE3266F0583F972670",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000708 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000708",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "CB386ED62CD70FB6EBB7C6CC4E7160BC",
                    "op" : null,
                    "opc" : "50315BBDC358D243C50F4DA37E24DEB8",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000709 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000709",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "CD767F64F462B3D6A7B2DED7CABCFFED",
                    "op" : null,
                    "opc" : "57520CBD2DADD420DBAB50DFD1824F5D",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000710 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000710",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "9E89A32BFED4A158520F35C3997E5358",
                    "op" : null,
                    "opc" : "19F11E09DEA83F46AFF23245B882E9BA",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000711 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000711",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4F4B622A7810A6A445796CCECF4421C8",
                    "op" : null,
                    "opc" : "79DD875EDA56F381B51947CC3C8C00B6",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000712 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000712",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D1E6BE62B4B9BC98C7D02CCA3FBA4D07",
                    "op" : null,
                    "opc" : "C58F0351E61AB0F05624841D52DBFECA",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000713 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000713",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8F172B1D317ADCF93CED2961A1412C14",
                    "op" : null,
                    "opc" : "2129CA9799C39B084FA23F243F1F1561",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000714 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000714",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "F8C6F3865D92217878BE9804B8719085",
                    "op" : null,
                    "opc" : "255489154B3D178D7A6E83DEDD08024B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000715 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000715",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8B3EC801B6B277CC1A3D24798F99FF39",
                    "op" : null,
                    "opc" : "590A62FCF4BB243B4651094D9CCC9FBE",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000716 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000716",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "5BE158D3C5620822E489B0E10B8293C4",
                    "op" : null,
                    "opc" : "D25C1A71B80645B9B9360366DA3C65C0",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000717 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000717",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "9CA465F3332CB3DDF360551F77619970",
                    "op" : null,
                    "opc" : "1510223C2FA7BBD2C0D41AC04039F74E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000718 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000718",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "BA4CE183A3741C45854DC2191F491BF6",
                    "op" : null,
                    "opc" : "01FF14BE6D9B572CD9F4A913D5D59D97",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000719 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000719",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "DF1CF19090239A236DBD0932ACDEC467",
                    "op" : null,
                    "opc" : "18DD4A259DEAE542B94C03E4994410B9",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000720 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000720",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "15EDE3F5995E157DF8CA24D018FBD7B4",
                    "op" : null,
                    "opc" : "E88532D9253CB91F88714FC933BECBB0",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000721 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000721",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6D3F20CD3A79040A14BC950D1555980E",
                    "op" : null,
                    "opc" : "2CB705A746A3518518BB4D9F564F8850",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000722 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000722",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "DA84C63A33E6FDB9704FE2CE72BD75F6",
                    "op" : null,
                    "opc" : "80696383FC9B96CA53E80FE6E85D561B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000723 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000723",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "92758CE646CD410B1C023D56AE87B5A4",
                    "op" : null,
                    "opc" : "02F186961C114EA1C1867ACCE8F9D4E0",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000724 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000724",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "A56666D247B91F0935A64B23B0621263",
                    "op" : null,
                    "opc" : "AF3671A854B3FD05BD7E1DE566369100",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000725 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000725",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "574F5FC9A89CF8BB30D6CB732D46773A",
                    "op" : null,
                    "opc" : "C26FFE569CB75F2852039513167FDF60",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000726 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000726",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "86F12D088F65E1EAFEED72BC30E4E3B3",
                    "op" : null,
                    "opc" : "B2A046978BA21C9DB1BFCD1CF6751925",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000727 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000727",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "34C545B80540FFF72ED420921AF04944",
                    "op" : null,
                    "opc" : "FE34C06A4C39D798AF6D5CBCD4B30E84",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000728 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000728",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "1258B4AF33C9922F6C34FBCA2BFCC817",
                    "op" : null,
                    "opc" : "473054E2506CFC55089402E2A0C0AA89",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000729 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000729",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "1817907095C0A3800696D4014033D172",
                    "op" : null,
                    "opc" : "ACCDE790F3883C429EDDDF1659CDF701",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000730 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000730",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "DE3AECA016524F12294BB8C0B8AB4F4A",
                    "op" : null,
                    "opc" : "2BCDA89785C58B87E42604FFAC257269",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000731 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000731",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "BE66873C0643C78B61C95A4D958DF3C8",
                    "op" : null,
                    "opc" : "470C18EBBFAF3145EA48BA438CA650BF",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000732 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000732",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "AC52C2E844F37AB028D2465E200C9E64",
                    "op" : null,
                    "opc" : "85D09B1EDFA759DDFDFDB61C080FC246",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000733 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000733",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "BABBE985502784DE22F67B85CCA15CE6",
                    "op" : null,
                    "opc" : "F140094AE095C59256F58997FEAE7B6D",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000734 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000734",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D4DB268E96B11401669363019EE594E9",
                    "op" : null,
                    "opc" : "42A456CF6D54539639471072033CF826",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000735 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000735",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "2C035F3967435D081E15DB7C3A051E4B",
                    "op" : null,
                    "opc" : "D63636B3E95B2F8784190E19647BA575",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000736 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000736",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "11A4C219EC917FE4B357107F4FF9188A",
                    "op" : null,
                    "opc" : "EF71E35ED8BDA4BF2C20A8D367DF07D9",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000737 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000737",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7DCF598CEDB51EEA378E1E1990793FA1",
                    "op" : null,
                    "opc" : "51E462D4E4EC3FC5D8036A285735B175",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000738 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000738",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B03135BBBA2A97CB8ABAF3234D210D30",
                    "op" : null,
                    "opc" : "4F181742BE9AA916DB6262AA3D7F3889",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000739 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000739",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4FFF92AAAC68D564BB7CB2B617D99911",
                    "op" : null,
                    "opc" : "D08377DF70394F02E7962F6D6416BEE9",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000740 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000740",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "443BD48545DEC190EB79C54F964E121F",
                    "op" : null,
                    "opc" : "E2B61FC2AB039A157F746AE603222638",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000741 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000741",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "5C50168280710B74F6BDF5B8F0B08D0A",
                    "op" : null,
                    "opc" : "0DEC4BBAB20308D38A47BA34CA1F8D29",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000742 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000742",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8DB5CE76F198BC8DDA5018F02BB1EB86",
                    "op" : null,
                    "opc" : "79A08CCD45EFA68A3662D4CF2F4ADC01",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000743 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000743",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "C976A5AC0488DA864E335C7B02DAD6C5",
                    "op" : null,
                    "opc" : "DB5DC82731A20A6AD958AF807EFB3E2B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000744 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000744",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "2F707587692FF86E82735FDC03BCE07D",
                    "op" : null,
                    "opc" : "CE36F059ED0D6A6C9E0DC0E3F5E60766",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000745 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000745",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B2DA32E3E925B124D03B237E72F3E7B7",
                    "op" : null,
                    "opc" : "D757BB9C0B602EE1B6394335248C4B73",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000746 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000746",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6617D66F96C169C90B77CACDD7ED6B40",
                    "op" : null,
                    "opc" : "93DA44C4392737BB75BAAF9F24A46E38",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000747 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000747",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "964D8DCAFCD851A5ABE9C7A1496FD3DD",
                    "op" : null,
                    "opc" : "341CB476B450ED48EAB5EF4FD2EE6E3F",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000748 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000748",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8A62A6595FFE8C50FF0609528B2BECAE",
                    "op" : null,
                    "opc" : "BDFD27FA1012145402365EF890280196",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000749 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000749",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E24837E8B213312A3D6370FB84753E75",
                    "op" : null,
                    "opc" : "B2055B867D8B4F7F7D0453B863EF3997",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000750 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000750",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "334A2CC76C49D27DC192A6403EC6719C",
                    "op" : null,
                    "opc" : "4F23167ABAB0380F5F8AAD913D94E5F2",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000751 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000751",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "A6E95DAFF92FA3B0146A2063681090AC",
                    "op" : null,
                    "opc" : "493CD3788820D38B8B2FB3E23C0F93F3",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000752 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000752",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "FBBA3D18D38119B5F8555659DFCB12E5",
                    "op" : null,
                    "opc" : "A2AE07A2E49DBA2687D249554222A7AD",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000753 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000753",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "DD9BAAC4D76D266A0162091B23C6DB28",
                    "op" : null,
                    "opc" : "4F06E549E56C45D97274B210574E8D3A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000754 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000754",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(6),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "CD6CB68556C278085B51A4510696C052",
                    "op" : null,
                    "opc" : "AA32B0EC2AACC8F754B374AC58FA6956",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000755 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000755",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "1966B9B29FEF9F7DAB9950E28D061F89",
                    "op" : null,
                    "opc" : "D5EA6659832263729D798A795DBB004F",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000756 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000756",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "5E6A85EF3EF5993C57240A01353EE781",
                    "op" : null,
                    "opc" : "9601890499F32F41D5D3CADA1D2A4EF1",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000757 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000757",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E6BBF711C0E69CCE87AFF6B88C3FE752",
                    "op" : null,
                    "opc" : "7BA2B45342353415B6401FFDD27EF1C7",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000758 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000758",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "69CF637851F0829D8DC4650EDC9C73A0",
                    "op" : null,
                    "opc" : "DFD2F4107C7C4DB0124684F8946FEB20",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000759 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000759",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "99B2717EF552D86D52276EB6D5FFD590",
                    "op" : null,
                    "opc" : "F4FE87A9F3EB015AFD5EE2A8CA306F44",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000760 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000760",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7B43F69B495FB6FD88A8F97CB398DD16",
                    "op" : null,
                    "opc" : "3D0A7E534A3335A3FE900CA6BA62FA77",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000761 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000761",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8BB5BA47A624D94FCF7D4E33993702FD",
                    "op" : null,
                    "opc" : "696B42533F6F47DC893DE1B1D6C8EE7E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000762 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000762",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8B3BAEDB0329E733324DE45364A8D751",
                    "op" : null,
                    "opc" : "9F43E677B4C6DA1F6E3FFE0D73862B97",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000763 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000763",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "64022F33990323729E6A8913F2B95B02",
                    "op" : null,
                    "opc" : "22A3144DBE824A7981D7984B90E4A76C",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000764 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000764",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "C21BA7AF5C7565C287BA22846921F176",
                    "op" : null,
                    "opc" : "87E31607088781C759D13AB4B4176A37",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000765 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000765",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "2E41121CEF35896D91106A06FF89517E",
                    "op" : null,
                    "opc" : "B02C8174D242FF57F9DA8FA7C43CE64B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000766 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000766",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "095D835E558B2F0CE826902F3CE1EA1F",
                    "op" : null,
                    "opc" : "623DE4B66954EB814CE27DECAEA49029",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000767 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000767",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "95375D0D9F73D0BD635DE0C0FB173BB8",
                    "op" : null,
                    "opc" : "669FB7307CF27586471599A7B6C88B94",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000768 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000768",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "381110481ED98CEB575F4C0F1EDD2772",
                    "op" : null,
                    "opc" : "DAB7499F8A8C18D2E5B16B60D0BF7C3B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000769 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000769",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "F94669AE0B52A4D49A3C1C4E694914E0",
                    "op" : null,
                    "opc" : "AED8AFE78F920BB731E8B3F54FD9ADF6",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000770 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000770",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "225FF000D0913FC2DA62C25BB1888449",
                    "op" : null,
                    "opc" : "62108C3B6856996FDADB43E4A38EE739",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000771 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000771",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "361E25EAC11A24929CD6E46CFEC42284",
                    "op" : null,
                    "opc" : "F05C79ED40DD5118E199136C517683A7",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000772 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000772",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "C99480E3C3D56907BA3D64125B68643C",
                    "op" : null,
                    "opc" : "B42B468438E659A721E1D4954C91D027",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000773 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000773",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "356244403F1613AFC6DB86F5693123FE",
                    "op" : null,
                    "opc" : "ADB89F74B205924FF93F6D1733B41EAC",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000774 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000774",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8F2234A7985B9FE28FFDAD1BC53A7FE6",
                    "op" : null,
                    "opc" : "A33806577F3345FAD7A82B2AF890C34E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000775 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000775",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "CEB3DF8F1C7EE06AC56278870D429ED5",
                    "op" : null,
                    "opc" : "C1E6F7F1B1872BCEBF5586AEC1478691",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000776 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000776",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "9CE6D5F594BCA9974BF65CA2197F2BAE",
                    "op" : null,
                    "opc" : "69F0DB136A7C53FF7963DB6827035654",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000777 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000777",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "01EFB7CF8901EBDA1FFC506B6E34ED93",
                    "op" : null,
                    "opc" : "57A12DCC1F53D623E88989243269DB4C",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000778 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000778",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4DB37FAAC884D986066C4659A684ACD5",
                    "op" : null,
                    "opc" : "9E6F5DF424BC895798285327B22E63B3",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000779 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000779",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "EB3571262B2425B40D8F682B0E27C4A3",
                    "op" : null,
                    "opc" : "52D9494454FE1F490900EDF7FCE0AA55",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000780 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000780",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "034D7F5F5278B1D1F73273BF07939E10",
                    "op" : null,
                    "opc" : "72D34D06F705C4B71DBBCFD36377CED8",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000781 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000781",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "10EEAA4AB37CE3541601D4BABC163FD1",
                    "op" : null,
                    "opc" : "D73A907DBA19C0B2359579D87D5AD95E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000782 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000782",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "BDA5DE045E62EEA98A984DE43BCC035E",
                    "op" : null,
                    "opc" : "764883A7A435E92FD17D5E88EEB6C53D",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000783 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000783",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "85B57164879284EB7913054665E86C21",
                    "op" : null,
                    "opc" : "E2AABF083354262952D17ADDFEC970CF",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000784 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000784",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D8E2A1EC5985C385B64DF49B977E12FD",
                    "op" : null,
                    "opc" : "C8367A1C739E686702FBE689DAC9F53A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000785 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000785",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "DD245E35D8D766D467DA3409A3A59F4E",
                    "op" : null,
                    "opc" : "45495A0DA6A51425B8D93B0F1B2B2D8E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000786 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000786",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7D1BFBC367577A286F3FF27AB2D4F069",
                    "op" : null,
                    "opc" : "4CCB448FFF28306FA008A5626D9996B2",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000787 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000787",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "1F841412D3D206480F2ECC104F9293DA",
                    "op" : null,
                    "opc" : "663CA2CD37A5AE39D9093C169A902E0A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000788 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000788",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8074969A44A7F88051C38FFA822527EC",
                    "op" : null,
                    "opc" : "03E07F8C40F55C643C00D3E4FB024EDC",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000789 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000789",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "5541105F642D69904705646E277EECE3",
                    "op" : null,
                    "opc" : "056A087137586C03DBFB38B1683DDD4B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000790 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000790",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6C9093ACB759CF2BDB450474BB232D10",
                    "op" : null,
                    "opc" : "4B4F0656624B0633558D99D6553496E3",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000791 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000791",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E80507928706CC02C35A5E5EE1475891",
                    "op" : null,
                    "opc" : "F673E5B1933127ABA8069C7ACC9AED2A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000792 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000792",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "9408FE71188BE146ABBCAFFBF76BD4CC",
                    "op" : null,
                    "opc" : "DCF9666DACC6A29F861F5BF8FE3D6B56",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000793 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000793",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "C2F9ADFDDF4141ADFBCD111DB455A1E0",
                    "op" : null,
                    "opc" : "A89BAC9EE8E78A1241675CADE9F3232D",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000794 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000794",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "3B9E7AEF885D7A0CE0E83737D04CE665",
                    "op" : null,
                    "opc" : "16535211A2BE430D4605E089D97B23B0",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000795 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000795",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "02A93916BB54B264999B6BFB7FC168ED",
                    "op" : null,
                    "opc" : "6EEF2C9AB06DA32D9E5F2A08FD3EA283",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000796 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000796",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "FF06BB254EDB1D14EF4BFF3036CB3D10",
                    "op" : null,
                    "opc" : "14FD262442358A69967CBC5300A26009",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000797 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000797",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "DE47BC73B823ADCA495DB852C10CDB47",
                    "op" : null,
                    "opc" : "2DB17055D03EC44683C945BCB8FB1198",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000798 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000798",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "C680F8EACC62E28A3A1FB26487EAD455",
                    "op" : null,
                    "opc" : "EEB2C916F37B241AA20F84DB766612CF",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000799 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000799",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4EA3B0A3B56663EA13ED5CAF21B28B50",
                    "op" : null,
                    "opc" : "08587AF7FCA857DA379444DB6844653B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000800 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000800",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "64D17A38098B9FD382BDFD5AA0A585FB",
                    "op" : null,
                    "opc" : "BB55FC378FCA150251FB914B08880C45",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000801 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000801",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "9AD31077699EDC7FFE30B5952E5FB1E6",
                    "op" : null,
                    "opc" : "B3214A2D9E6966AEDA76F75AF5C176A7",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000802 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000802",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "A28D70C898DCDB41DC1618AE6C1DB853",
                    "op" : null,
                    "opc" : "2A1F5944E72521BFC3C471F59E569BFD",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000803 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000803",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "352FB6E9336317B76F7259BCCDBF1572",
                    "op" : null,
                    "opc" : "51C258D014837E74F5691CB6B136ADA5",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000804 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000804",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(1),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6F1F101583A61A42952B1223BF94A0FA",
                    "op" : null,
                    "opc" : "3CF2633CF5B927622557E28DC7D76D33",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000805 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000805",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "CAB2A4604A21CC889051430C360C7B8C",
                    "op" : null,
                    "opc" : "661F0EF97D1586FB8E78890C95586E95",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000806 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000806",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7E8E3081446C6CCFA7FE5F21A663F02B",
                    "op" : null,
                    "opc" : "F62CEDAD800D34500A10932A13AD0A01",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000807 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000807",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7A61A36FC0441F176EB9E5A9DCEC95EF",
                    "op" : null,
                    "opc" : "226A7BB85B656ED03A68928E200A5A8E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000808 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000808",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "486B1138346C135C04FE1BDD116C6E2F",
                    "op" : null,
                    "opc" : "BE35CF2C34D151462F9FAB97A2D5E7C0",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000809 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000809",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(3),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "003C0A4932086AB4DE91E57C300C5EE2",
                    "op" : null,
                    "opc" : "11A28FCC251302B1A4A5D1B5EAA04426",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000810 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000810",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "ED640793F347CCEC50A9B40BBB98B9B3",
                    "op" : null,
                    "opc" : "7B254FAFB69CA4EFAC14A0730E6D4F28",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000811 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000811",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B7C8D13F757BC4436AE281D3B35C1E8E",
                    "op" : null,
                    "opc" : "BAF29A93D16A80DDDF402F76FCC5D0E3",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000812 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000812",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "BBDFEF5EF4D76C8664AD999BF91BA592",
                    "op" : null,
                    "opc" : "ED13BB45C54547E62E756B84667C9756",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000813 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000813",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D0A604EE1621362A1A0A5B72282C7FC3",
                    "op" : null,
                    "opc" : "2A82F3E259C78F6D901CC295A8C9ADC7",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000814 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000814",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(5),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "F945A2A8E1D308561825515EC317EDFE",
                    "op" : null,
                    "opc" : "0615116448832DED945F4762115ADC1F",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000815 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000815",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "F97DC4124EA2701647ED1FD0C3A5C58D",
                    "op" : null,
                    "opc" : "AADB78A7AE8C18D83ACDA7B0CB811D9E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000816 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000816",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "0C932C1C24A0327BD7065E33BF814236",
                    "op" : null,
                    "opc" : "30439E0AE411F1F1F98B83A660E2E152",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000817 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000817",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E525EE89F84319F479888051B1052A1B",
                    "op" : null,
                    "opc" : "2F028C33382FC63CA264EE703F936808",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000818 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000818",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "959D24672C45C9CD66ABBD67E197137A",
                    "op" : null,
                    "opc" : "10E7F59B1CAA32181384524159325202",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000819 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000819",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(2),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "27F87DA5BA8C072D62C5B51C3EA49478",
                    "op" : null,
                    "opc" : "CEBB7328C01B1A0801194D0FCE541667",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000820 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000820",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "71CCCE573F78A3BCDA50A3B6D6D2FF0E",
                    "op" : null,
                    "opc" : "8F65630842E99AB7F0CFBC1494ED56AA",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000821 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000821",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "16C9E8D327963F931EF35F797F08A867",
                    "op" : null,
                    "opc" : "283617F200D69F3AA8CE0D440C574F28",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000822 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000822",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "1A1A4ED483CDB1117374E922AAA5C476",
                    "op" : null,
                    "opc" : "D15C6F5A5EB64F5763BFA67F6B96BEA7",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000823 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000823",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "456DE4C84B2EBDD94C4D258D520DD34D",
                    "op" : null,
                    "opc" : "25E5881A6C3DF3704A4112446A85E66A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000824 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000824",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "9EED210D6E56586F6A02E544D41E9AF1",
                    "op" : null,
                    "opc" : "60E881B4B686AEC46EA3932DE42896C6",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000825 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000825",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "0DF7F8E3DADD40E4186D47BEE0FFF3D4",
                    "op" : null,
                    "opc" : "33493E97E804CBCC9EC140AEEAFAFC94",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000826 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000826",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D2C8FCDAD287102DD51B0329C80A1F31",
                    "op" : null,
                    "opc" : "A8DF18C9585013FFAD0CFD7F3A20214C",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000827 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000827",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "F5A8E3E63BFB2EDEAC8E8BFC475A4BB4",
                    "op" : null,
                    "opc" : "5A36ED4EA29CD718E76558D0865FEF71",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000828 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000828",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "413AD39FD3901775E242E3AB2DE2CBFE",
                    "op" : null,
                    "opc" : "77272291294E6AA850A2EABBEFA31812",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000829 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000829",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "5B4E277D8CB01BFDA228993CBC9EA84E",
                    "op" : null,
                    "opc" : "23015BBEA200C4625BE7998BFCC65C64",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000830 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000830",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "25D72C86C97D152EB2C85447541E0BCA",
                    "op" : null,
                    "opc" : "488B6C24107BBAAC149E44A61522FE14",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000831 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000831",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "451F11322E2CDF98AC91EFF62C1FD8E2",
                    "op" : null,
                    "opc" : "003F05451DADE524942FAEE04F69BD5E",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000832 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000832",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7606F54E34264A018B22C4D7040F42EE",
                    "op" : null,
                    "opc" : "9707D247E3E8C51106ED44045DB66736",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000833 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000833",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "41D504E015D9AC1C3DAFECABA79DF923",
                    "op" : null,
                    "opc" : "A5FEF89A5DC1AA8E00B13815BCB66816",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000834 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000834",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "0ECACA63A1AFBF4F367A30E0466F98FF",
                    "op" : null,
                    "opc" : "6331B91DA6D847F911B76C3357EEB325",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000835 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000835",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B99FE8ED5A511CDD81748883697542EC",
                    "op" : null,
                    "opc" : "A1045C54077016F6DA8E68A64F1480CE",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000836 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000836",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D4BEA71E58780400FDF2674403AE9C42",
                    "op" : null,
                    "opc" : "893D63BAB991058D35E297DABB5BACAB",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000837 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000837",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6D0BBC7F1FD358D897CC72F2798FA7E8",
                    "op" : null,
                    "opc" : "CD33BE1BBEB504B45BA46F1D165C68A2",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000838 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000838",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "8045F0746225FE12EB4F2F3A2F18477F",
                    "op" : null,
                    "opc" : "AC3BE3D415F9D1C9C7612BD433E21187",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000839 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000839",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "0099D0C8530EF3F28185F083E02E02E0",
                    "op" : null,
                    "opc" : "DABD6526638ADF1A896376F9F39567A0",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000840 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000840",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "0D1D2F0F83C09D50533F86D57EABC1E0",
                    "op" : null,
                    "opc" : "4620B64D1AAC809DD63F852CC608C3BE",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000841 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000841",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7237F9EDAD90DF1F02E81EBDFB404EB5",
                    "op" : null,
                    "opc" : "22E2431D853C5A7482EF0895B0BF55FD",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000842 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000842",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7683B36ACF1F7E3D681EB10F9F599D32",
                    "op" : null,
                    "opc" : "EDA59EF1C37ED0362E3FD7BC3005FE27",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000843 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000843",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B5822B33F5C981F264F9A6FC15046076",
                    "op" : null,
                    "opc" : "607CA27276A630E33B9328B013B01CEC",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000844 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000844",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "7237F9C5F0C6A776D92E1C58FD08D5A7",
                    "op" : null,
                    "opc" : "5033853EF0474B4DA1ABF8E7A001564B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000845 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000845",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "60E609783A49F0CE0897602BAABB5857",
                    "op" : null,
                    "opc" : "3D829960ACB7F6CD0FC54223B6DBCEB9",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000846 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000846",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "D8B1A84DBBAD49839E8EC9ED7F70BEF6",
                    "op" : null,
                    "opc" : "68F7483075E37ECA79E2CDE6B1A8E4BC",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000847 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000847",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E19E5969E4660451563607970C8A7087",
                    "op" : null,
                    "opc" : "0590F957BC8EA06A5664E5BEE47D17C6",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000848 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000848",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "2395D31121D4A85539914A867A1E62EE",
                    "op" : null,
                    "opc" : "A44888EF2E3510034355403C78E64C53",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000849 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000849",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "E6777AAD808E8C72502872A7D4104CDA",
                    "op" : null,
                    "opc" : "34672879A74F886758367AA3B28C5CF2",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000850 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000850",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "14A656363654941842B57DA0532F04F2",
                    "op" : null,
                    "opc" : "408735AE37BA9C5DD80E9273B485A4EB",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000851 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000851",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "2A6A434ADA77D9736E66DC88C2ABD38A",
                    "op" : null,
                    "opc" : "AF2F5675C75EDD776B40C9BD31619E6D",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000852 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000852",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "92491F3626A87248678BFEE8F7487EA9",
                    "op" : null,
                    "opc" : "EEF08E9C4C7A3B2A635A876A6EC766ED",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000853 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000853",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6B9EE293A16F1193FDC8202553078078",
                    "op" : null,
                    "opc" : "7C3D4B9992A49747C5778DDC4C6BEE83",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000854 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000854",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "653162662CF2C72F344D0B3F683679A4",
                    "op" : null,
                    "opc" : "3400674828945B099A55758C045B1B7A",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000855 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000855",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4A8F12C22C6B3ABB7201076B8A631E31",
                    "op" : null,
                    "opc" : "8E7BBE37AD13D757BFCE71D6F28C441B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000856 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000856",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "3189C0F9A85E8CF5CB4B33F094B6B3C4",
                    "op" : null,
                    "opc" : "B30BDBEABCDC6B10DC1536990831EAEE",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000857 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000857",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "3DB1F6E1F8B1700330CB767C3B228D84",
                    "op" : null,
                    "opc" : "85D2840FB110C611779B002F26A32C02",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000858 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000858",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "38C61574AAB5E7EA0E51B0C5CF719AA8",
                    "op" : null,
                    "opc" : "DD0970DA371647739F1E71A2B251A6E7",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000859 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000859",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "336DCBACD12F3A031CB280B1A1164604",
                    "op" : null,
                    "opc" : "CBE5240F3B36196EF3F5EB7922A82080",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000860 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000860",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "3472642DF23AFF64B82997D5CC7947FE",
                    "op" : null,
                    "opc" : "1B1F37F9E6A3F2E26A9789E22FBDC0CC",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000861 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000861",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "6F38ABBB843070FE21A918A5C19B6237",
                    "op" : null,
                    "opc" : "916C0FFDC46EFE9621BD8182A1B3FA43",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000862 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000862",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "16180E2A4D0D7E08276A8AFD5E45BF4C",
                    "op" : null,
                    "opc" : "D453EA2CD42E59AE09665F124DC0A605",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000863 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000863",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B6E569D0512ADB04A0A95347FA0F63E7",
                    "op" : null,
                    "opc" : "6FDB9723FEC5221634706E711FF221DD",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000864 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000864",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "4296C1003985B3D4B779A3A7E8C3BB3C",
                    "op" : null,
                    "opc" : "CC268970FCAC4A5268A247250D566FFE",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000865 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000865",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "A83D0B0C00BAF942B7C78BE696F4CE9D",
                    "op" : null,
                    "opc" : "12001C15D9B1293174E68261A239D233",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000866 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000866",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "15B8C387927C10BE2FBC25CBB58D2612",
                    "op" : null,
                    "opc" : "332C74ED0BB5E8CA64223B3A7694D7A4",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000867 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000867",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "CFBBC778DC1ADF0E809123641F846EF6",
                    "op" : null,
                    "opc" : "D33CAD17C2713301C1B9985E67762937",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000868 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000868",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "1AEDA61487DDC60944284546A2061F8E",
                    "op" : null,
                    "opc" : "0E569B90D2CE34FA5054326FC1990305",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000869 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000869",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(7),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "A35E02FC4584D6554308096DCA935901",
                    "op" : null,
                    "opc" : "3FB26B074C7EA8E22D64F777B69D1B67",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000870 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000870",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "A3A97B8401F2CAEFCE3EAFB87C36BAE2",
                    "op" : null,
                    "opc" : "8C165F6B39B2FBDD58759FFD2F0690DB",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000871 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000871",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B2B6582999D1DA57552BCB2E6266987F",
                    "op" : null,
                    "opc" : "86DE64CC57CE34B66E5D9B5B1DA6A7D8",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000872 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000872",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "F572EAD53180008C0BFE227A6A963D8B",
                    "op" : null,
                    "opc" : "811A49658ED39458AD1D0DC794EEFB2B",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000873 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000873",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B5235BB009729B9085FBF89155ECF9C3",
                    "op" : null,
                    "opc" : "9C62C8357C98FD23DA94619A675390C1",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000874 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000874",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "sd": "000002",
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "59EF4797466AD15880C829C0CF5D3682",
                    "op" : null,
                    "opc" : "6C48C4B7B3EE64F2D06952B3A7D7C557",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000875 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000875",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "EAF0939C49D4D86C82AE28393789A9CD",
                    "op" : null,
                    "opc" : "B30C7C588B47E7472A9032AA8D5DA559",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000876 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000876",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "633CD431E765DFB1287290CBEF1E7B56",
                    "op" : null,
                    "opc" : "1DD59246ED654E65DF494D5BFEA794AA",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000877 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000877",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "AF0D0C3947E765FD79AFF5F966F3C7BE",
                    "op" : null,
                    "opc" : "753CDCF2E56F664CCC4E15B1B729C771",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000878 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000878",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "971100E52BA306BC3351B3560FA9C13D",
                    "op" : null,
                    "opc" : "48082AC8F6E0A37AA5FD6EA4ECE916E5",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
docker exec amf /open5gs/misc/db/open5gs-dbctl --db_uri=mongodb://172.22.0.2/open5gs remove 001010000000879 >/dev/null 2>&1 || true
docker exec amf mongosh --eval 'db.subscribers.insertOne(
            {
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "001010000000879",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {
                    "sst": NumberInt(1),
                    "default_indicator": true,
                    "session": [
                    {
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        { "index": NumberInt(9),
                            "arp":
                            {
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }
                        },
                        "ambr":
                        {
                            "downlink": { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                            "uplink": { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                        },
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }],
                    "_id": new ObjectId(),
                }],
                "security":
                {
                    "k" : "B0803CDBF1FC7DDDAAF22BCC80281EDD",
                    "op" : null,
                    "opc" : "AED3A064405A89A9E9988FC7A2E4B495",
                    "amf" : "8000",
                },
                "ambr" :
                {
                    "downlink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) },
                    "uplink" : { "value": NumberInt(1000000000), "unit": NumberInt(0) }
                },
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }
            );' mongodb://172.22.0.2/open5gs
