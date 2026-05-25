package com.attendance.util;

import static org.bson.codecs.configuration.CodecRegistries.fromProviders;
import static org.bson.codecs.configuration.CodecRegistries.fromRegistries;

import com.mongodb.MongoClientSettings;
import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;
import org.bson.codecs.configuration.CodecRegistry;
import org.bson.codecs.pojo.PojoCodecProvider;

public class MongoUtil {
    private static MongoClient mongoClient = null;
    private static MongoDatabase database = null;

    static {
        try {
            // Configure CodecRegistry to automatically translate POJOs to BSON Documents
            CodecRegistry pojoCodecRegistry = fromRegistries(
                MongoClientSettings.getDefaultCodecRegistry(),
                fromProviders(PojoCodecProvider.builder().automatic(true).build())
            );

            // Connect to local MongoDB instance
            mongoClient = MongoClients.create("mongodb://localhost:27017");
            
            // Get database student_attendance with POJO codec registered
            database = mongoClient.getDatabase("student_attendance").withCodecRegistry(pojoCodecRegistry);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static MongoDatabase getDatabase() {
        return database;
    }

    public static void close() {
        if (mongoClient != null) {
            mongoClient.close();
        }
    }
}
