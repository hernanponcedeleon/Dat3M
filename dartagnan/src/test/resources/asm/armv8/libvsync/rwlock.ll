; ModuleID = '/opt/libvsync/test/spinlock/rwlock.c'
source_filename = "/opt/libvsync/test/spinlock/rwlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.rwlock_s = type { i32, %struct.vatomic32_s, %struct.semaphore_s }
%struct.vatomic32_s = type { i32 }
%struct.semaphore_s = type { %struct.vatomic32_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !74
@.str = private unnamed_addr constant [25 x i8] c"g_cs_x and g_cs_y differ\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [32 x i8] c"a && \22g_cs_x and g_cs_y differ\22\00", align 1, !dbg !25
@.str.2 = private unnamed_addr constant [55 x i8] c"/opt/libvsync/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !30
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !35
@.str.3 = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.4 = private unnamed_addr constant [12 x i8] c"g_cs_x == 2\00", align 1, !dbg !49
@lock = dso_local global %struct.rwlock_s { i32 1073741824, %struct.vatomic32_s zeroinitializer, %struct.semaphore_s { %struct.vatomic32_s { i32 1073741824 } } }, align 4, !dbg !54

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !84 {
  ret void, !dbg !87
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !88 {
  ret void, !dbg !89
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !90 {
  ret void, !dbg !91
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !92 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !96, !DIExpression(), !97)
  br label %3, !dbg !98

3:                                                ; preds = %1
  br label %4, !dbg !99

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !101
  br label %6, !dbg !101

6:                                                ; preds = %4
  br label %7, !dbg !103

7:                                                ; preds = %6
  br label %8, !dbg !101

8:                                                ; preds = %7
  br label %9, !dbg !99

9:                                                ; preds = %8
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !105
  %11 = add i32 %10, 1, !dbg !105
  store i32 %11, ptr @g_cs_x, align 4, !dbg !105
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !106
  %13 = add i32 %12, 1, !dbg !106
  store i32 %13, ptr @g_cs_y, align 4, !dbg !106
  ret void, !dbg !107
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !108 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !109, !DIExpression(), !110)
  br label %4, !dbg !111

4:                                                ; preds = %1
  br label %5, !dbg !112

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !114
  br label %7, !dbg !114

7:                                                ; preds = %5
  br label %8, !dbg !116

8:                                                ; preds = %7
  br label %9, !dbg !114

9:                                                ; preds = %8
  br label %10, !dbg !112

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !118, !DIExpression(), !119)
  %11 = load i32, ptr @g_cs_x, align 4, !dbg !120
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !121
  %13 = icmp eq i32 %11, %12, !dbg !122
  %14 = zext i1 %13 to i32, !dbg !122
  store i32 %14, ptr %3, align 4, !dbg !119
  %15 = load i32, ptr %3, align 4, !dbg !123
  %16 = icmp ne i32 %15, 0, !dbg !123
  br i1 %16, label %17, label %19, !dbg !123

17:                                               ; preds = %10
  br i1 true, label %18, label %19, !dbg !126

18:                                               ; preds = %17
  br label %20, !dbg !126

19:                                               ; preds = %17, %10
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 122, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !123
  unreachable, !dbg !123

20:                                               ; preds = %18
  ret void, !dbg !127
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !128 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !129
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !129
  %3 = icmp eq i32 %1, %2, !dbg !129
  br i1 %3, label %4, label %5, !dbg !132

4:                                                ; preds = %0
  br label %6, !dbg !132

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 127, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !129
  unreachable, !dbg !129

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !133
  %8 = icmp eq i32 %7, 2, !dbg !133
  br i1 %8, label %9, label %10, !dbg !136

9:                                                ; preds = %6
  br label %11, !dbg !136

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !133
  unreachable, !dbg !133

11:                                               ; preds = %9
  ret void, !dbg !137
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !138 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !142, !DIExpression(), !148)
  call void @init(), !dbg !149
  call void @verification_loop_bound(i32 noundef 3), !dbg !150
    #dbg_declare(ptr %3, !151, !DIExpression(), !153)
  store i64 0, ptr %3, align 8, !dbg !153
  br label %6, !dbg !154

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !155
  %8 = icmp ult i64 %7, 2, !dbg !157
  br i1 %8, label %9, label %18, !dbg !158

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !159
  %11 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %10, !dbg !161
  %12 = load i64, ptr %3, align 8, !dbg !162
  %13 = inttoptr i64 %12 to ptr, !dbg !163
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !164
  br label %15, !dbg !165

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !166
  %17 = add i64 %16, 1, !dbg !166
  store i64 %17, ptr %3, align 8, !dbg !166
  br label %6, !dbg !167, !llvm.loop !168

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 4), !dbg !171
    #dbg_declare(ptr %4, !172, !DIExpression(), !174)
  store i64 2, ptr %4, align 8, !dbg !174
  br label %19, !dbg !175

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !176
  %21 = icmp ult i64 %20, 3, !dbg !178
  br i1 %21, label %22, label %31, !dbg !179

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !180
  %24 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %23, !dbg !182
  %25 = load i64, ptr %4, align 8, !dbg !183
  %26 = inttoptr i64 %25 to ptr, !dbg !184
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !185
  br label %28, !dbg !186

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !187
  %30 = add i64 %29, 1, !dbg !187
  store i64 %30, ptr %4, align 8, !dbg !187
  br label %19, !dbg !188, !llvm.loop !189

31:                                               ; preds = %19
  call void @post(), !dbg !191
  call void @verification_loop_bound(i32 noundef 4), !dbg !192
    #dbg_declare(ptr %5, !193, !DIExpression(), !195)
  store i64 0, ptr %5, align 8, !dbg !195
  br label %32, !dbg !196

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !197
  %34 = icmp ult i64 %33, 3, !dbg !199
  br i1 %34, label %35, label %43, !dbg !200

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !201
  %37 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %36, !dbg !203
  %38 = load i64, ptr %37, align 8, !dbg !203
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !204
  br label %40, !dbg !205

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !206
  %42 = add i64 %41, 1, !dbg !206
  store i64 %42, ptr %5, align 8, !dbg !206
  br label %32, !dbg !207, !llvm.loop !208

43:                                               ; preds = %32
  call void @check(), !dbg !210
  call void @fini(), !dbg !211
  ret i32 0, !dbg !212
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !213 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !215, !DIExpression(), !216)
  %3 = load i32, ptr %2, align 4, !dbg !217
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !218
  ret void, !dbg !219
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !220 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !223, !DIExpression(), !224)
    #dbg_declare(ptr %3, !225, !DIExpression(), !226)
  %4 = load ptr, ptr %2, align 8, !dbg !227
  %5 = ptrtoint ptr %4 to i64, !dbg !228
  %6 = trunc i64 %5 to i32, !dbg !229
  store i32 %6, ptr %3, align 4, !dbg !226
  %7 = load i32, ptr %3, align 4, !dbg !230
  call void @writer_acquire(i32 noundef %7), !dbg !231
  %8 = load i32, ptr %3, align 4, !dbg !232
  call void @writer_cs(i32 noundef %8), !dbg !233
  %9 = load i32, ptr %3, align 4, !dbg !234
  call void @writer_release(i32 noundef %9), !dbg !235
  ret ptr null, !dbg !236
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !237 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !238, !DIExpression(), !239)
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  %4 = load ptr, ptr %2, align 8, !dbg !242
  %5 = ptrtoint ptr %4 to i64, !dbg !243
  %6 = trunc i64 %5 to i32, !dbg !244
  store i32 %6, ptr %3, align 4, !dbg !241
  %7 = load i32, ptr %3, align 4, !dbg !245
  call void @reader_acquire(i32 noundef %7), !dbg !246
  %8 = load i32, ptr %3, align 4, !dbg !247
  call void @reader_cs(i32 noundef %8), !dbg !248
  %9 = load i32, ptr %3, align 4, !dbg !249
  call void @reader_release(i32 noundef %9), !dbg !250
  ret ptr null, !dbg !251
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !252 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !253, !DIExpression(), !254)
  br label %3, !dbg !255

3:                                                ; preds = %1
  br label %4, !dbg !256

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !258
  br label %6, !dbg !258

6:                                                ; preds = %4
  br label %7, !dbg !260

7:                                                ; preds = %6
  br label %8, !dbg !258

8:                                                ; preds = %7
  br label %9, !dbg !256

9:                                                ; preds = %8
  call void @rwlock_write_acquire(ptr noundef @lock), !dbg !262
  ret void, !dbg !263
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_write_acquire(ptr noundef %0) #0 !dbg !264 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  %3 = load ptr, ptr %2, align 8, !dbg !270
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !271
  %5 = call i32 @vatomic32_await_eq_set_rlx(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !272
  %6 = load ptr, ptr %2, align 8, !dbg !273
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !274
  %8 = load ptr, ptr %2, align 8, !dbg !275
  %9 = getelementptr inbounds %struct.rwlock_s, ptr %8, i32 0, i32 0, !dbg !276
  %10 = load i32, ptr %9, align 4, !dbg !276
  call void @semaphore_acquire(ptr noundef %7, i32 noundef %10), !dbg !277
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !279 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !280, !DIExpression(), !281)
  br label %3, !dbg !282

3:                                                ; preds = %1
  br label %4, !dbg !283

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !285
  br label %6, !dbg !285

6:                                                ; preds = %4
  br label %7, !dbg !287

7:                                                ; preds = %6
  br label %8, !dbg !285

8:                                                ; preds = %7
  br label %9, !dbg !283

9:                                                ; preds = %8
  call void @rwlock_write_release(ptr noundef @lock), !dbg !289
  ret void, !dbg !290
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_write_release(ptr noundef %0) #0 !dbg !291 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
  %3 = load ptr, ptr %2, align 8, !dbg !294
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !295
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !296
  %5 = load ptr, ptr %2, align 8, !dbg !297
  %6 = getelementptr inbounds %struct.rwlock_s, ptr %5, i32 0, i32 2, !dbg !298
  %7 = load ptr, ptr %2, align 8, !dbg !299
  %8 = getelementptr inbounds %struct.rwlock_s, ptr %7, i32 0, i32 0, !dbg !300
  %9 = load i32, ptr %8, align 4, !dbg !300
  call void @semaphore_release(ptr noundef %6, i32 noundef %9), !dbg !301
  ret void, !dbg !302
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !303 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !304, !DIExpression(), !305)
  br label %3, !dbg !306

3:                                                ; preds = %1
  br label %4, !dbg !307

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !309
  br label %6, !dbg !309

6:                                                ; preds = %4
  br label %7, !dbg !311

7:                                                ; preds = %6
  br label %8, !dbg !309

8:                                                ; preds = %7
  br label %9, !dbg !307

9:                                                ; preds = %8
  call void @rwlock_read_acquire(ptr noundef @lock), !dbg !313
  ret void, !dbg !314
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_read_acquire(ptr noundef %0) #0 !dbg !315 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !316, !DIExpression(), !317)
  %3 = load ptr, ptr %2, align 8, !dbg !318
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !319
  %5 = call i32 @vatomic32_await_eq_rlx(ptr noundef %4, i32 noundef 0), !dbg !320
  %6 = load ptr, ptr %2, align 8, !dbg !321
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !322
  call void @semaphore_acquire(ptr noundef %7, i32 noundef 1), !dbg !323
  ret void, !dbg !324
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !325 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !326, !DIExpression(), !327)
  br label %3, !dbg !328

3:                                                ; preds = %1
  br label %4, !dbg !329

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !331
  br label %6, !dbg !331

6:                                                ; preds = %4
  br label %7, !dbg !333

7:                                                ; preds = %6
  br label %8, !dbg !331

8:                                                ; preds = %7
  br label %9, !dbg !329

9:                                                ; preds = %8
  call void @rwlock_read_release(ptr noundef @lock), !dbg !335
  ret void, !dbg !336
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_read_release(ptr noundef %0) #0 !dbg !337 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !338, !DIExpression(), !339)
  %3 = load ptr, ptr %2, align 8, !dbg !340
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 2, !dbg !341
  call void @semaphore_release(ptr noundef %4, i32 noundef 1), !dbg !342
  ret void, !dbg !343
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_set_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !344 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !349, !DIExpression(), !350)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !351, !DIExpression(), !352)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !353, !DIExpression(), !354)
  br label %7, !dbg !355

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 8, !dbg !356
  %9 = load i32, ptr %5, align 4, !dbg !358
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !359
  br label %11, !dbg !360

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8, !dbg !361
  %13 = load i32, ptr %5, align 4, !dbg !362
  %14 = load i32, ptr %6, align 4, !dbg !363
  %15 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !364
  %16 = load i32, ptr %5, align 4, !dbg !365
  %17 = icmp ne i32 %15, %16, !dbg !366
  br i1 %17, label %7, label %18, !dbg !360, !llvm.loop !367

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !369
  ret i32 %19, !dbg !370
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !371 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !375, !DIExpression(), !376)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !377, !DIExpression(), !378)
  %5 = load ptr, ptr %3, align 8, !dbg !379
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !380
  %7 = load i32, ptr %4, align 4, !dbg !381
  %8 = load i32, ptr %4, align 4, !dbg !382
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !383
  ret void, !dbg !384
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !385 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !388, !DIExpression(), !389)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !390, !DIExpression(), !391)
    #dbg_declare(ptr %5, !392, !DIExpression(), !393)
  %7 = load i32, ptr %4, align 4, !dbg !394
  store i32 %7, ptr %5, align 4, !dbg !393
    #dbg_declare(ptr %6, !395, !DIExpression(), !396)
  store i32 0, ptr %6, align 4, !dbg !396
  call void @verification_loop_begin(), !dbg !397
  br label %8, !dbg !397

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !399
  %9 = load ptr, ptr %3, align 8, !dbg !399
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !399
  store i32 %10, ptr %6, align 4, !dbg !399
  %11 = load i32, ptr %4, align 4, !dbg !399
  %12 = icmp ne i32 %10, %11, !dbg !399
  br i1 %12, label %13, label %14, !dbg !399

13:                                               ; preds = %8
  br label %15, !dbg !399

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !399
  br label %15, !dbg !399

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !399
  %17 = icmp ne i32 %16, 0, !dbg !397
  br i1 %17, label %18, label %23, !dbg !397

18:                                               ; preds = %15
  br label %19, !dbg !401

19:                                               ; preds = %18
  br label %20, !dbg !403

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !405
  store i32 %21, ptr %5, align 4, !dbg !406
  br label %22, !dbg !407

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !399
  br label %8, !dbg !399, !llvm.loop !408

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !410
  ret i32 %24, !dbg !411
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !412 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !414, !DIExpression(), !415)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !416, !DIExpression(), !417)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !418, !DIExpression(), !419)
    #dbg_declare(ptr %7, !420, !DIExpression(), !421)
  %10 = load i32, ptr %5, align 4, !dbg !422
  store i32 %10, ptr %7, align 4, !dbg !421
  call void asm sideeffect "", "~{memory}"() #5, !dbg !423, !srcloc !424
  %11 = load ptr, ptr %4, align 8, !dbg !425
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !426
  %13 = load i32, ptr %6, align 4, !dbg !427
  store i32 %13, ptr %8, align 4, !dbg !428
  %14 = load i32, ptr %7, align 4, !dbg !428
  %15 = load i32, ptr %8, align 4, !dbg !428
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !428
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !428
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !428
  br i1 %18, label %20, label %19, !dbg !428

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !428
  br label %20, !dbg !428

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !428
  store i8 %21, ptr %9, align 1, !dbg !428
  %22 = load i8, ptr %9, align 1, !dbg !428
  %23 = trunc i8 %22 to i1, !dbg !428
  call void asm sideeffect "", "~{memory}"() #5, !dbg !429, !srcloc !430
  %24 = load i32, ptr %7, align 4, !dbg !431
  ret i32 %24, !dbg !432
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !433 {
  ret void, !dbg !434
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !435 {
  ret void, !dbg !436
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !437 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !440, !DIExpression(), !441)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !442, !srcloc !443
    #dbg_declare(ptr %3, !444, !DIExpression(), !445)
  %5 = load ptr, ptr %2, align 8, !dbg !446
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !447
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !448
  store i32 %7, ptr %4, align 4, !dbg !448
  %8 = load i32, ptr %4, align 4, !dbg !448
  store i32 %8, ptr %3, align 4, !dbg !445
  call void asm sideeffect "", "~{memory}"() #5, !dbg !449, !srcloc !450
  %9 = load i32, ptr %3, align 4, !dbg !451
  ret i32 %9, !dbg !452
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !453 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !456, !DIExpression(), !457)
  ret void, !dbg !458
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !459 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !460, !DIExpression(), !461)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !462, !DIExpression(), !463)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !464, !DIExpression(), !465)
    #dbg_declare(ptr %7, !466, !DIExpression(), !467)
  store i32 0, ptr %7, align 4, !dbg !467
    #dbg_declare(ptr %8, !468, !DIExpression(), !469)
  %9 = load ptr, ptr %4, align 8, !dbg !470
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !471
  store i32 %10, ptr %8, align 4, !dbg !469
  br label %11, !dbg !472

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !473
  store i32 %12, ptr %7, align 4, !dbg !475
  br label %13, !dbg !476

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !477
  %15 = load i32, ptr %5, align 4, !dbg !478
  %16 = icmp uge i32 %14, %15, !dbg !479
  %17 = xor i1 %16, true, !dbg !480
  br i1 %17, label %18, label %22, !dbg !476

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 8, !dbg !481
  %20 = load i32, ptr %7, align 4, !dbg !483
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !484
  store i32 %21, ptr %7, align 4, !dbg !485
  br label %13, !dbg !476, !llvm.loop !486

22:                                               ; preds = %13
  br label %23, !dbg !488

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 8, !dbg !489
  %25 = load i32, ptr %7, align 4, !dbg !490
  %26 = load i32, ptr %7, align 4, !dbg !491
  %27 = load i32, ptr %6, align 4, !dbg !492
  %28 = sub i32 %26, %27, !dbg !493
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !494
  store i32 %29, ptr %8, align 4, !dbg !495
  %30 = load i32, ptr %7, align 4, !dbg !496
  %31 = icmp ne i32 %29, %30, !dbg !497
  br i1 %31, label %11, label %32, !dbg !488, !llvm.loop !498

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !500
  ret i32 %33, !dbg !501
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !502 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !503, !DIExpression(), !504)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !505, !DIExpression(), !506)
    #dbg_declare(ptr %5, !507, !DIExpression(), !508)
  store i32 0, ptr %5, align 4, !dbg !508
  call void @verification_loop_begin(), !dbg !509
  br label %6, !dbg !509

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !511
  %7 = load ptr, ptr %3, align 8, !dbg !511
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !511
  store i32 %8, ptr %5, align 4, !dbg !511
  %9 = load i32, ptr %5, align 4, !dbg !511
  %10 = load i32, ptr %4, align 4, !dbg !511
  %11 = icmp eq i32 %9, %10, !dbg !511
  br i1 %11, label %12, label %13, !dbg !511

12:                                               ; preds = %6
  br label %14, !dbg !511

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !511
  br label %14, !dbg !511

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !511
  %16 = icmp ne i32 %15, 0, !dbg !509
  br i1 %16, label %17, label %21, !dbg !509

17:                                               ; preds = %14
  br label %18, !dbg !513

18:                                               ; preds = %17
  br label %19, !dbg !515

19:                                               ; preds = %18
  br label %20, !dbg !517

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !511
  br label %6, !dbg !511, !llvm.loop !518

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !520
  ret i32 %22, !dbg !521
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !522 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !523, !DIExpression(), !524)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !525, !DIExpression(), !526)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !527, !DIExpression(), !528)
    #dbg_declare(ptr %7, !529, !DIExpression(), !530)
  %10 = load i32, ptr %5, align 4, !dbg !531
  store i32 %10, ptr %7, align 4, !dbg !530
  call void asm sideeffect "", "~{memory}"() #5, !dbg !532, !srcloc !533
  %11 = load ptr, ptr %4, align 8, !dbg !534
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !535
  %13 = load i32, ptr %6, align 4, !dbg !536
  store i32 %13, ptr %8, align 4, !dbg !537
  %14 = load i32, ptr %7, align 4, !dbg !537
  %15 = load i32, ptr %8, align 4, !dbg !537
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !537
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !537
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !537
  br i1 %18, label %20, label %19, !dbg !537

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !537
  br label %20, !dbg !537

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !537
  store i8 %21, ptr %9, align 1, !dbg !537
  %22 = load i8, ptr %9, align 1, !dbg !537
  %23 = trunc i8 %22 to i1, !dbg !537
  call void asm sideeffect "", "~{memory}"() #5, !dbg !538, !srcloc !539
  %24 = load i32, ptr %7, align 4, !dbg !540
  ret i32 %24, !dbg !541
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !542 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !545, !DIExpression(), !546)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !547, !DIExpression(), !548)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !549, !srcloc !550
  %6 = load ptr, ptr %3, align 8, !dbg !551
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !552
  %8 = load i32, ptr %4, align 4, !dbg !553
  store i32 %8, ptr %5, align 4, !dbg !554
  %9 = load i32, ptr %5, align 4, !dbg !554
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !554
  call void asm sideeffect "", "~{memory}"() #5, !dbg !555, !srcloc !556
  ret void, !dbg !557
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !558 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !559, !DIExpression(), !560)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !561, !DIExpression(), !562)
  %5 = load ptr, ptr %3, align 8, !dbg !563
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !564
  %7 = load i32, ptr %4, align 4, !dbg !565
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !566
  ret void, !dbg !567
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !568 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !569, !DIExpression(), !570)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !571, !DIExpression(), !572)
  %5 = load ptr, ptr %3, align 8, !dbg !573
  %6 = load i32, ptr %4, align 4, !dbg !574
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !575
  ret void, !dbg !576
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !577 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !578, !DIExpression(), !579)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !580, !DIExpression(), !581)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !582, !srcloc !583
    #dbg_declare(ptr %5, !584, !DIExpression(), !585)
  %8 = load ptr, ptr %3, align 8, !dbg !586
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !587
  %10 = load i32, ptr %4, align 4, !dbg !588
  store i32 %10, ptr %6, align 4, !dbg !589
  %11 = load i32, ptr %6, align 4, !dbg !589
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !589
  store i32 %12, ptr %7, align 4, !dbg !589
  %13 = load i32, ptr %7, align 4, !dbg !589
  store i32 %13, ptr %5, align 4, !dbg !585
  call void asm sideeffect "", "~{memory}"() #5, !dbg !590, !srcloc !591
  %14 = load i32, ptr %5, align 4, !dbg !592
  ret i32 %14, !dbg !593
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!76, !77, !78, !79, !80, !81, !82}
!llvm.ident = !{!83}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 107, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rwlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 79, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !35, !41, !46, !49, !54, !0, !74}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 122, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 200, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 25)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 122, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 256, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 32)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 122, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 440, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 55)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !20, line: 122, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 208, elements: !39)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!39 = !{!40}
!40 = !DISubrange(count: 26)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !20, line: 127, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 17)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !20, line: 127, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !44)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !20, line: 128, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 12)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !56, line: 17, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/rwlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !58, line: 55, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/rwlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "da7cc8a3fa44a15d7deb7caf7af85b14")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rwlock_s", file: !58, line: 51, size: 96, elements: !60)
!60 = !{!61, !62, !68}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !59, file: !58, line: 52, baseType: !6, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "wb", scope: !59, file: !58, line: 53, baseType: !63, size: 32, align: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !64, line: 35, baseType: !65)
!64 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !64, line: 33, size: 32, align: 32, elements: !66)
!66 = !{!67}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !65, file: !64, line: 34, baseType: !6, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "rs", scope: !59, file: !58, line: 54, baseType: !69, size: 32, offset: 64)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "semaphore_t", file: !70, line: 23, baseType: !71)
!70 = !DIFile(filename: "libvsync/include/vsync/spinlock/semaphore.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bacec207ec49ce6e19e7aeaabf30f612")
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "semaphore_s", file: !70, line: 21, size: 32, elements: !72)
!72 = !{!73}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !71, file: !70, line: 22, baseType: !63, size: 32, align: 32)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 108, type: !6, isLocal: true, isDefinition: true)
!76 = !{i32 7, !"Dwarf Version", i32 5}
!77 = !{i32 2, !"Debug Info Version", i32 3}
!78 = !{i32 1, !"wchar_size", i32 4}
!79 = !{i32 8, !"PIC Level", i32 2}
!80 = !{i32 7, !"PIE Level", i32 2}
!81 = !{i32 7, !"uwtable", i32 2}
!82 = !{i32 7, !"frame-pointer", i32 1}
!83 = !{!"Debian clang version 19.1.7 (3+b1)"}
!84 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 51, type: !85, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DISubroutineType(types: !86)
!86 = !{null}
!87 = !DILocation(line: 53, column: 1, scope: !84)
!88 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 60, type: !85, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!89 = !DILocation(line: 62, column: 1, scope: !88)
!90 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 69, type: !85, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!91 = !DILocation(line: 71, column: 1, scope: !90)
!92 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 111, type: !93, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !6}
!95 = !{}
!96 = !DILocalVariable(name: "tid", arg: 1, scope: !92, file: !20, line: 111, type: !6)
!97 = !DILocation(line: 111, column: 21, scope: !92)
!98 = !DILocation(line: 113, column: 5, scope: !92)
!99 = !DILocation(line: 113, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !92, file: !20, line: 113, column: 5)
!101 = !DILocation(line: 113, column: 5, scope: !102)
!102 = distinct !DILexicalBlock(scope: !100, file: !20, line: 113, column: 5)
!103 = !DILocation(line: 113, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !102, file: !20, line: 113, column: 5)
!105 = !DILocation(line: 114, column: 11, scope: !92)
!106 = !DILocation(line: 115, column: 11, scope: !92)
!107 = !DILocation(line: 116, column: 1, scope: !92)
!108 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 118, type: !93, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!109 = !DILocalVariable(name: "tid", arg: 1, scope: !108, file: !20, line: 118, type: !6)
!110 = !DILocation(line: 118, column: 21, scope: !108)
!111 = !DILocation(line: 120, column: 5, scope: !108)
!112 = !DILocation(line: 120, column: 5, scope: !113)
!113 = distinct !DILexicalBlock(scope: !108, file: !20, line: 120, column: 5)
!114 = !DILocation(line: 120, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !113, file: !20, line: 120, column: 5)
!116 = !DILocation(line: 120, column: 5, scope: !117)
!117 = distinct !DILexicalBlock(scope: !115, file: !20, line: 120, column: 5)
!118 = !DILocalVariable(name: "a", scope: !108, file: !20, line: 121, type: !12)
!119 = !DILocation(line: 121, column: 14, scope: !108)
!120 = !DILocation(line: 121, column: 19, scope: !108)
!121 = !DILocation(line: 121, column: 29, scope: !108)
!122 = !DILocation(line: 121, column: 26, scope: !108)
!123 = !DILocation(line: 122, column: 5, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !20, line: 122, column: 5)
!125 = distinct !DILexicalBlock(scope: !108, file: !20, line: 122, column: 5)
!126 = !DILocation(line: 122, column: 5, scope: !125)
!127 = !DILocation(line: 123, column: 1, scope: !108)
!128 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 125, type: !85, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!129 = !DILocation(line: 127, column: 5, scope: !130)
!130 = distinct !DILexicalBlock(scope: !131, file: !20, line: 127, column: 5)
!131 = distinct !DILexicalBlock(scope: !128, file: !20, line: 127, column: 5)
!132 = !DILocation(line: 127, column: 5, scope: !131)
!133 = !DILocation(line: 128, column: 5, scope: !134)
!134 = distinct !DILexicalBlock(scope: !135, file: !20, line: 128, column: 5)
!135 = distinct !DILexicalBlock(scope: !128, file: !20, line: 128, column: 5)
!136 = !DILocation(line: 128, column: 5, scope: !135)
!137 = !DILocation(line: 129, column: 1, scope: !128)
!138 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 155, type: !139, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!139 = !DISubroutineType(types: !140)
!140 = !{!141}
!141 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!142 = !DILocalVariable(name: "t", scope: !138, file: !20, line: 157, type: !143)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 192, elements: !146)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !145, line: 27, baseType: !16)
!145 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!146 = !{!147}
!147 = !DISubrange(count: 3)
!148 = !DILocation(line: 157, column: 15, scope: !138)
!149 = !DILocation(line: 164, column: 5, scope: !138)
!150 = !DILocation(line: 166, column: 5, scope: !138)
!151 = !DILocalVariable(name: "i", scope: !152, file: !20, line: 167, type: !13)
!152 = distinct !DILexicalBlock(scope: !138, file: !20, line: 167, column: 5)
!153 = !DILocation(line: 167, column: 21, scope: !152)
!154 = !DILocation(line: 167, column: 10, scope: !152)
!155 = !DILocation(line: 167, column: 28, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !20, line: 167, column: 5)
!157 = !DILocation(line: 167, column: 30, scope: !156)
!158 = !DILocation(line: 167, column: 5, scope: !152)
!159 = !DILocation(line: 168, column: 33, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !20, line: 167, column: 47)
!161 = !DILocation(line: 168, column: 31, scope: !160)
!162 = !DILocation(line: 168, column: 56, scope: !160)
!163 = !DILocation(line: 168, column: 48, scope: !160)
!164 = !DILocation(line: 168, column: 15, scope: !160)
!165 = !DILocation(line: 169, column: 5, scope: !160)
!166 = !DILocation(line: 167, column: 43, scope: !156)
!167 = !DILocation(line: 167, column: 5, scope: !156)
!168 = distinct !{!168, !158, !169, !170}
!169 = !DILocation(line: 169, column: 5, scope: !152)
!170 = !{!"llvm.loop.mustprogress"}
!171 = !DILocation(line: 171, column: 5, scope: !138)
!172 = !DILocalVariable(name: "i", scope: !173, file: !20, line: 172, type: !13)
!173 = distinct !DILexicalBlock(scope: !138, file: !20, line: 172, column: 5)
!174 = !DILocation(line: 172, column: 21, scope: !173)
!175 = !DILocation(line: 172, column: 10, scope: !173)
!176 = !DILocation(line: 172, column: 35, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !20, line: 172, column: 5)
!178 = !DILocation(line: 172, column: 37, scope: !177)
!179 = !DILocation(line: 172, column: 5, scope: !173)
!180 = !DILocation(line: 173, column: 33, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !20, line: 172, column: 54)
!182 = !DILocation(line: 173, column: 31, scope: !181)
!183 = !DILocation(line: 173, column: 56, scope: !181)
!184 = !DILocation(line: 173, column: 48, scope: !181)
!185 = !DILocation(line: 173, column: 15, scope: !181)
!186 = !DILocation(line: 174, column: 5, scope: !181)
!187 = !DILocation(line: 172, column: 50, scope: !177)
!188 = !DILocation(line: 172, column: 5, scope: !177)
!189 = distinct !{!189, !179, !190, !170}
!190 = !DILocation(line: 174, column: 5, scope: !173)
!191 = !DILocation(line: 176, column: 5, scope: !138)
!192 = !DILocation(line: 178, column: 5, scope: !138)
!193 = !DILocalVariable(name: "i", scope: !194, file: !20, line: 179, type: !13)
!194 = distinct !DILexicalBlock(scope: !138, file: !20, line: 179, column: 5)
!195 = !DILocation(line: 179, column: 21, scope: !194)
!196 = !DILocation(line: 179, column: 10, scope: !194)
!197 = !DILocation(line: 179, column: 28, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !20, line: 179, column: 5)
!199 = !DILocation(line: 179, column: 30, scope: !198)
!200 = !DILocation(line: 179, column: 5, scope: !194)
!201 = !DILocation(line: 180, column: 30, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !20, line: 179, column: 47)
!203 = !DILocation(line: 180, column: 28, scope: !202)
!204 = !DILocation(line: 180, column: 15, scope: !202)
!205 = !DILocation(line: 181, column: 5, scope: !202)
!206 = !DILocation(line: 179, column: 43, scope: !198)
!207 = !DILocation(line: 179, column: 5, scope: !198)
!208 = distinct !{!208, !200, !209, !170}
!209 = !DILocation(line: 181, column: 5, scope: !194)
!210 = !DILocation(line: 188, column: 5, scope: !138)
!211 = !DILocation(line: 189, column: 5, scope: !138)
!212 = !DILocation(line: 191, column: 5, scope: !138)
!213 = distinct !DISubprogram(name: "verification_loop_bound", scope: !214, file: !214, line: 79, type: !93, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!214 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!215 = !DILocalVariable(name: "bound", arg: 1, scope: !213, file: !214, line: 79, type: !6)
!216 = !DILocation(line: 79, column: 35, scope: !213)
!217 = !DILocation(line: 81, column: 27, scope: !213)
!218 = !DILocation(line: 81, column: 5, scope: !213)
!219 = !DILocation(line: 82, column: 1, scope: !213)
!220 = distinct !DISubprogram(name: "writer", scope: !20, file: !20, line: 134, type: !221, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!221 = !DISubroutineType(types: !222)
!222 = !{!5, !5}
!223 = !DILocalVariable(name: "arg", arg: 1, scope: !220, file: !20, line: 134, type: !5)
!224 = !DILocation(line: 134, column: 14, scope: !220)
!225 = !DILocalVariable(name: "tid", scope: !220, file: !20, line: 136, type: !6)
!226 = !DILocation(line: 136, column: 15, scope: !220)
!227 = !DILocation(line: 136, column: 44, scope: !220)
!228 = !DILocation(line: 136, column: 32, scope: !220)
!229 = !DILocation(line: 136, column: 21, scope: !220)
!230 = !DILocation(line: 137, column: 20, scope: !220)
!231 = !DILocation(line: 137, column: 5, scope: !220)
!232 = !DILocation(line: 138, column: 15, scope: !220)
!233 = !DILocation(line: 138, column: 5, scope: !220)
!234 = !DILocation(line: 139, column: 20, scope: !220)
!235 = !DILocation(line: 139, column: 5, scope: !220)
!236 = !DILocation(line: 140, column: 5, scope: !220)
!237 = distinct !DISubprogram(name: "reader", scope: !20, file: !20, line: 144, type: !221, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!238 = !DILocalVariable(name: "arg", arg: 1, scope: !237, file: !20, line: 144, type: !5)
!239 = !DILocation(line: 144, column: 14, scope: !237)
!240 = !DILocalVariable(name: "tid", scope: !237, file: !20, line: 146, type: !6)
!241 = !DILocation(line: 146, column: 15, scope: !237)
!242 = !DILocation(line: 146, column: 44, scope: !237)
!243 = !DILocation(line: 146, column: 32, scope: !237)
!244 = !DILocation(line: 146, column: 21, scope: !237)
!245 = !DILocation(line: 147, column: 20, scope: !237)
!246 = !DILocation(line: 147, column: 5, scope: !237)
!247 = !DILocation(line: 148, column: 15, scope: !237)
!248 = !DILocation(line: 148, column: 5, scope: !237)
!249 = !DILocation(line: 149, column: 20, scope: !237)
!250 = !DILocation(line: 149, column: 5, scope: !237)
!251 = !DILocation(line: 151, column: 5, scope: !237)
!252 = distinct !DISubprogram(name: "writer_acquire", scope: !56, file: !56, line: 20, type: !93, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!253 = !DILocalVariable(name: "tid", arg: 1, scope: !252, file: !56, line: 20, type: !6)
!254 = !DILocation(line: 20, column: 26, scope: !252)
!255 = !DILocation(line: 22, column: 5, scope: !252)
!256 = !DILocation(line: 22, column: 5, scope: !257)
!257 = distinct !DILexicalBlock(scope: !252, file: !56, line: 22, column: 5)
!258 = !DILocation(line: 22, column: 5, scope: !259)
!259 = distinct !DILexicalBlock(scope: !257, file: !56, line: 22, column: 5)
!260 = !DILocation(line: 22, column: 5, scope: !261)
!261 = distinct !DILexicalBlock(scope: !259, file: !56, line: 22, column: 5)
!262 = !DILocation(line: 23, column: 5, scope: !252)
!263 = !DILocation(line: 24, column: 1, scope: !252)
!264 = distinct !DISubprogram(name: "rwlock_write_acquire", scope: !58, file: !58, line: 88, type: !265, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!265 = !DISubroutineType(types: !266)
!266 = !{null, !267}
!267 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!268 = !DILocalVariable(name: "l", arg: 1, scope: !264, file: !58, line: 88, type: !267)
!269 = !DILocation(line: 88, column: 32, scope: !264)
!270 = !DILocation(line: 90, column: 33, scope: !264)
!271 = !DILocation(line: 90, column: 36, scope: !264)
!272 = !DILocation(line: 90, column: 5, scope: !264)
!273 = !DILocation(line: 91, column: 24, scope: !264)
!274 = !DILocation(line: 91, column: 27, scope: !264)
!275 = !DILocation(line: 91, column: 31, scope: !264)
!276 = !DILocation(line: 91, column: 34, scope: !264)
!277 = !DILocation(line: 91, column: 5, scope: !264)
!278 = !DILocation(line: 92, column: 1, scope: !264)
!279 = distinct !DISubprogram(name: "writer_release", scope: !56, file: !56, line: 26, type: !93, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!280 = !DILocalVariable(name: "tid", arg: 1, scope: !279, file: !56, line: 26, type: !6)
!281 = !DILocation(line: 26, column: 26, scope: !279)
!282 = !DILocation(line: 28, column: 5, scope: !279)
!283 = !DILocation(line: 28, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !279, file: !56, line: 28, column: 5)
!285 = !DILocation(line: 28, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !284, file: !56, line: 28, column: 5)
!287 = !DILocation(line: 28, column: 5, scope: !288)
!288 = distinct !DILexicalBlock(scope: !286, file: !56, line: 28, column: 5)
!289 = !DILocation(line: 29, column: 5, scope: !279)
!290 = !DILocation(line: 30, column: 1, scope: !279)
!291 = distinct !DISubprogram(name: "rwlock_write_release", scope: !58, file: !58, line: 120, type: !265, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!292 = !DILocalVariable(name: "l", arg: 1, scope: !291, file: !58, line: 120, type: !267)
!293 = !DILocation(line: 120, column: 32, scope: !291)
!294 = !DILocation(line: 122, column: 26, scope: !291)
!295 = !DILocation(line: 122, column: 29, scope: !291)
!296 = !DILocation(line: 122, column: 5, scope: !291)
!297 = !DILocation(line: 123, column: 24, scope: !291)
!298 = !DILocation(line: 123, column: 27, scope: !291)
!299 = !DILocation(line: 123, column: 31, scope: !291)
!300 = !DILocation(line: 123, column: 34, scope: !291)
!301 = !DILocation(line: 123, column: 5, scope: !291)
!302 = !DILocation(line: 124, column: 1, scope: !291)
!303 = distinct !DISubprogram(name: "reader_acquire", scope: !56, file: !56, line: 32, type: !93, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!304 = !DILocalVariable(name: "tid", arg: 1, scope: !303, file: !56, line: 32, type: !6)
!305 = !DILocation(line: 32, column: 26, scope: !303)
!306 = !DILocation(line: 34, column: 5, scope: !303)
!307 = !DILocation(line: 34, column: 5, scope: !308)
!308 = distinct !DILexicalBlock(scope: !303, file: !56, line: 34, column: 5)
!309 = !DILocation(line: 34, column: 5, scope: !310)
!310 = distinct !DILexicalBlock(scope: !308, file: !56, line: 34, column: 5)
!311 = !DILocation(line: 34, column: 5, scope: !312)
!312 = distinct !DILexicalBlock(scope: !310, file: !56, line: 34, column: 5)
!313 = !DILocation(line: 35, column: 5, scope: !303)
!314 = !DILocation(line: 36, column: 1, scope: !303)
!315 = distinct !DISubprogram(name: "rwlock_read_acquire", scope: !58, file: !58, line: 131, type: !265, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!316 = !DILocalVariable(name: "l", arg: 1, scope: !315, file: !58, line: 131, type: !267)
!317 = !DILocation(line: 131, column: 31, scope: !315)
!318 = !DILocation(line: 133, column: 29, scope: !315)
!319 = !DILocation(line: 133, column: 32, scope: !315)
!320 = !DILocation(line: 133, column: 5, scope: !315)
!321 = !DILocation(line: 134, column: 24, scope: !315)
!322 = !DILocation(line: 134, column: 27, scope: !315)
!323 = !DILocation(line: 134, column: 5, scope: !315)
!324 = !DILocation(line: 135, column: 1, scope: !315)
!325 = distinct !DISubprogram(name: "reader_release", scope: !56, file: !56, line: 38, type: !93, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!326 = !DILocalVariable(name: "tid", arg: 1, scope: !325, file: !56, line: 38, type: !6)
!327 = !DILocation(line: 38, column: 26, scope: !325)
!328 = !DILocation(line: 40, column: 5, scope: !325)
!329 = !DILocation(line: 40, column: 5, scope: !330)
!330 = distinct !DILexicalBlock(scope: !325, file: !56, line: 40, column: 5)
!331 = !DILocation(line: 40, column: 5, scope: !332)
!332 = distinct !DILexicalBlock(scope: !330, file: !56, line: 40, column: 5)
!333 = !DILocation(line: 40, column: 5, scope: !334)
!334 = distinct !DILexicalBlock(scope: !332, file: !56, line: 40, column: 5)
!335 = !DILocation(line: 41, column: 5, scope: !325)
!336 = !DILocation(line: 42, column: 1, scope: !325)
!337 = distinct !DISubprogram(name: "rwlock_read_release", scope: !58, file: !58, line: 157, type: !265, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!338 = !DILocalVariable(name: "l", arg: 1, scope: !337, file: !58, line: 157, type: !267)
!339 = !DILocation(line: 157, column: 31, scope: !337)
!340 = !DILocation(line: 159, column: 24, scope: !337)
!341 = !DILocation(line: 159, column: 27, scope: !337)
!342 = !DILocation(line: 159, column: 5, scope: !337)
!343 = !DILocation(line: 160, column: 1, scope: !337)
!344 = distinct !DISubprogram(name: "vatomic32_await_eq_set_rlx", scope: !345, file: !345, line: 7516, type: !346, scopeLine: 7517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!345 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!346 = !DISubroutineType(types: !347)
!347 = !{!6, !348, !6, !6}
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!349 = !DILocalVariable(name: "a", arg: 1, scope: !344, file: !345, line: 7516, type: !348)
!350 = !DILocation(line: 7516, column: 41, scope: !344)
!351 = !DILocalVariable(name: "c", arg: 2, scope: !344, file: !345, line: 7516, type: !6)
!352 = !DILocation(line: 7516, column: 54, scope: !344)
!353 = !DILocalVariable(name: "v", arg: 3, scope: !344, file: !345, line: 7516, type: !6)
!354 = !DILocation(line: 7516, column: 67, scope: !344)
!355 = !DILocation(line: 7518, column: 5, scope: !344)
!356 = !DILocation(line: 7519, column: 38, scope: !357)
!357 = distinct !DILexicalBlock(scope: !344, file: !345, line: 7518, column: 8)
!358 = !DILocation(line: 7519, column: 41, scope: !357)
!359 = !DILocation(line: 7519, column: 15, scope: !357)
!360 = !DILocation(line: 7520, column: 5, scope: !357)
!361 = !DILocation(line: 7520, column: 36, scope: !344)
!362 = !DILocation(line: 7520, column: 39, scope: !344)
!363 = !DILocation(line: 7520, column: 42, scope: !344)
!364 = !DILocation(line: 7520, column: 14, scope: !344)
!365 = !DILocation(line: 7520, column: 48, scope: !344)
!366 = !DILocation(line: 7520, column: 45, scope: !344)
!367 = distinct !{!367, !355, !368, !170}
!368 = !DILocation(line: 7520, column: 49, scope: !344)
!369 = !DILocation(line: 7521, column: 12, scope: !344)
!370 = !DILocation(line: 7521, column: 5, scope: !344)
!371 = distinct !DISubprogram(name: "semaphore_acquire", scope: !70, file: !70, line: 55, type: !372, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !374, !6}
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!375 = !DILocalVariable(name: "s", arg: 1, scope: !371, file: !70, line: 55, type: !374)
!376 = !DILocation(line: 55, column: 32, scope: !371)
!377 = !DILocalVariable(name: "i", arg: 2, scope: !371, file: !70, line: 55, type: !6)
!378 = !DILocation(line: 55, column: 45, scope: !371)
!379 = !DILocation(line: 60, column: 33, scope: !371)
!380 = !DILocation(line: 60, column: 36, scope: !371)
!381 = !DILocation(line: 60, column: 39, scope: !371)
!382 = !DILocation(line: 60, column: 42, scope: !371)
!383 = !DILocation(line: 60, column: 5, scope: !371)
!384 = !DILocation(line: 61, column: 1, scope: !371)
!385 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !345, file: !345, line: 4407, type: !386, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!386 = !DISubroutineType(types: !387)
!387 = !{!6, !348, !6}
!388 = !DILocalVariable(name: "a", arg: 1, scope: !385, file: !345, line: 4407, type: !348)
!389 = !DILocation(line: 4407, column: 37, scope: !385)
!390 = !DILocalVariable(name: "c", arg: 2, scope: !385, file: !345, line: 4407, type: !6)
!391 = !DILocation(line: 4407, column: 50, scope: !385)
!392 = !DILocalVariable(name: "ret", scope: !385, file: !345, line: 4409, type: !6)
!393 = !DILocation(line: 4409, column: 15, scope: !385)
!394 = !DILocation(line: 4409, column: 21, scope: !385)
!395 = !DILocalVariable(name: "o", scope: !385, file: !345, line: 4410, type: !6)
!396 = !DILocation(line: 4410, column: 15, scope: !385)
!397 = !DILocation(line: 4411, column: 5, scope: !398)
!398 = distinct !DILexicalBlock(scope: !385, file: !345, line: 4411, column: 5)
!399 = !DILocation(line: 4411, column: 5, scope: !400)
!400 = distinct !DILexicalBlock(scope: !398, file: !345, line: 4411, column: 5)
!401 = !DILocation(line: 4412, column: 9, scope: !402)
!402 = distinct !DILexicalBlock(scope: !400, file: !345, line: 4411, column: 52)
!403 = !DILocation(line: 4412, column: 9, scope: !404)
!404 = distinct !DILexicalBlock(scope: !402, file: !345, line: 4412, column: 9)
!405 = !DILocation(line: 4413, column: 15, scope: !402)
!406 = !DILocation(line: 4413, column: 13, scope: !402)
!407 = !DILocation(line: 4414, column: 5, scope: !402)
!408 = distinct !{!408, !397, !409, !170}
!409 = !DILocation(line: 4414, column: 5, scope: !398)
!410 = !DILocation(line: 4415, column: 12, scope: !385)
!411 = !DILocation(line: 4415, column: 5, scope: !385)
!412 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !413, file: !413, line: 1144, type: !346, scopeLine: 1145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!413 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!414 = !DILocalVariable(name: "a", arg: 1, scope: !412, file: !413, line: 1144, type: !348)
!415 = !DILocation(line: 1144, column: 36, scope: !412)
!416 = !DILocalVariable(name: "e", arg: 2, scope: !412, file: !413, line: 1144, type: !6)
!417 = !DILocation(line: 1144, column: 49, scope: !412)
!418 = !DILocalVariable(name: "v", arg: 3, scope: !412, file: !413, line: 1144, type: !6)
!419 = !DILocation(line: 1144, column: 62, scope: !412)
!420 = !DILocalVariable(name: "exp", scope: !412, file: !413, line: 1146, type: !6)
!421 = !DILocation(line: 1146, column: 15, scope: !412)
!422 = !DILocation(line: 1146, column: 32, scope: !412)
!423 = !DILocation(line: 1147, column: 5, scope: !412)
!424 = !{i64 2147951050}
!425 = !DILocation(line: 1148, column: 34, scope: !412)
!426 = !DILocation(line: 1148, column: 37, scope: !412)
!427 = !DILocation(line: 1148, column: 58, scope: !412)
!428 = !DILocation(line: 1148, column: 5, scope: !412)
!429 = !DILocation(line: 1151, column: 5, scope: !412)
!430 = !{i64 2147951104}
!431 = !DILocation(line: 1152, column: 12, scope: !412)
!432 = !DILocation(line: 1152, column: 5, scope: !412)
!433 = distinct !DISubprogram(name: "verification_loop_begin", scope: !214, file: !214, line: 28, type: !85, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!434 = !DILocation(line: 31, column: 1, scope: !433)
!435 = distinct !DISubprogram(name: "verification_spin_start", scope: !214, file: !214, line: 33, type: !85, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!436 = !DILocation(line: 36, column: 1, scope: !435)
!437 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !413, file: !413, line: 201, type: !438, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!438 = !DISubroutineType(types: !439)
!439 = !{!6, !348}
!440 = !DILocalVariable(name: "a", arg: 1, scope: !437, file: !413, line: 201, type: !348)
!441 = !DILocation(line: 201, column: 33, scope: !437)
!442 = !DILocation(line: 203, column: 5, scope: !437)
!443 = !{i64 2147945670}
!444 = !DILocalVariable(name: "tmp", scope: !437, file: !413, line: 204, type: !6)
!445 = !DILocation(line: 204, column: 15, scope: !437)
!446 = !DILocation(line: 205, column: 10, scope: !437)
!447 = !DILocation(line: 205, column: 13, scope: !437)
!448 = !DILocation(line: 204, column: 32, scope: !437)
!449 = !DILocation(line: 206, column: 5, scope: !437)
!450 = !{i64 2147945716}
!451 = !DILocation(line: 207, column: 12, scope: !437)
!452 = !DILocation(line: 207, column: 5, scope: !437)
!453 = distinct !DISubprogram(name: "verification_spin_end", scope: !214, file: !214, line: 38, type: !454, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!454 = !DISubroutineType(types: !455)
!455 = !{null, !141}
!456 = !DILocalVariable(name: "v", arg: 1, scope: !453, file: !214, line: 38, type: !141)
!457 = !DILocation(line: 38, column: 27, scope: !453)
!458 = !DILocation(line: 41, column: 1, scope: !453)
!459 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !345, file: !345, line: 5629, type: !346, scopeLine: 5630, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!460 = !DILocalVariable(name: "a", arg: 1, scope: !459, file: !345, line: 5629, type: !348)
!461 = !DILocation(line: 5629, column: 41, scope: !459)
!462 = !DILocalVariable(name: "c", arg: 2, scope: !459, file: !345, line: 5629, type: !6)
!463 = !DILocation(line: 5629, column: 54, scope: !459)
!464 = !DILocalVariable(name: "v", arg: 3, scope: !459, file: !345, line: 5629, type: !6)
!465 = !DILocation(line: 5629, column: 67, scope: !459)
!466 = !DILocalVariable(name: "cur", scope: !459, file: !345, line: 5631, type: !6)
!467 = !DILocation(line: 5631, column: 15, scope: !459)
!468 = !DILocalVariable(name: "old", scope: !459, file: !345, line: 5632, type: !6)
!469 = !DILocation(line: 5632, column: 15, scope: !459)
!470 = !DILocation(line: 5632, column: 40, scope: !459)
!471 = !DILocation(line: 5632, column: 21, scope: !459)
!472 = !DILocation(line: 5633, column: 5, scope: !459)
!473 = !DILocation(line: 5634, column: 15, scope: !474)
!474 = distinct !DILexicalBlock(scope: !459, file: !345, line: 5633, column: 8)
!475 = !DILocation(line: 5634, column: 13, scope: !474)
!476 = !DILocation(line: 5635, column: 9, scope: !474)
!477 = !DILocation(line: 5635, column: 18, scope: !474)
!478 = !DILocation(line: 5635, column: 25, scope: !474)
!479 = !DILocation(line: 5635, column: 22, scope: !474)
!480 = !DILocation(line: 5635, column: 16, scope: !474)
!481 = !DILocation(line: 5636, column: 43, scope: !482)
!482 = distinct !DILexicalBlock(scope: !474, file: !345, line: 5635, column: 29)
!483 = !DILocation(line: 5636, column: 46, scope: !482)
!484 = !DILocation(line: 5636, column: 19, scope: !482)
!485 = !DILocation(line: 5636, column: 17, scope: !482)
!486 = distinct !{!486, !476, !487, !170}
!487 = !DILocation(line: 5637, column: 9, scope: !474)
!488 = !DILocation(line: 5638, column: 5, scope: !474)
!489 = !DILocation(line: 5638, column: 43, scope: !459)
!490 = !DILocation(line: 5638, column: 46, scope: !459)
!491 = !DILocation(line: 5638, column: 51, scope: !459)
!492 = !DILocation(line: 5638, column: 57, scope: !459)
!493 = !DILocation(line: 5638, column: 55, scope: !459)
!494 = !DILocation(line: 5638, column: 21, scope: !459)
!495 = !DILocation(line: 5638, column: 19, scope: !459)
!496 = !DILocation(line: 5638, column: 64, scope: !459)
!497 = !DILocation(line: 5638, column: 61, scope: !459)
!498 = distinct !{!498, !472, !499, !170}
!499 = !DILocation(line: 5638, column: 67, scope: !459)
!500 = !DILocation(line: 5639, column: 12, scope: !459)
!501 = !DILocation(line: 5639, column: 5, scope: !459)
!502 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !345, file: !345, line: 4268, type: !386, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!503 = !DILocalVariable(name: "a", arg: 1, scope: !502, file: !345, line: 4268, type: !348)
!504 = !DILocation(line: 4268, column: 38, scope: !502)
!505 = !DILocalVariable(name: "c", arg: 2, scope: !502, file: !345, line: 4268, type: !6)
!506 = !DILocation(line: 4268, column: 51, scope: !502)
!507 = !DILocalVariable(name: "cur", scope: !502, file: !345, line: 4270, type: !6)
!508 = !DILocation(line: 4270, column: 15, scope: !502)
!509 = !DILocation(line: 4271, column: 5, scope: !510)
!510 = distinct !DILexicalBlock(scope: !502, file: !345, line: 4271, column: 5)
!511 = !DILocation(line: 4271, column: 5, scope: !512)
!512 = distinct !DILexicalBlock(scope: !510, file: !345, line: 4271, column: 5)
!513 = !DILocation(line: 4272, column: 9, scope: !514)
!514 = distinct !DILexicalBlock(scope: !512, file: !345, line: 4271, column: 59)
!515 = !DILocation(line: 4272, column: 9, scope: !516)
!516 = distinct !DILexicalBlock(scope: !514, file: !345, line: 4272, column: 9)
!517 = !DILocation(line: 4273, column: 5, scope: !514)
!518 = distinct !{!518, !509, !519, !170}
!519 = !DILocation(line: 4273, column: 5, scope: !510)
!520 = !DILocation(line: 4274, column: 12, scope: !502)
!521 = !DILocation(line: 4274, column: 5, scope: !502)
!522 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !413, file: !413, line: 1110, type: !346, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!523 = !DILocalVariable(name: "a", arg: 1, scope: !522, file: !413, line: 1110, type: !348)
!524 = !DILocation(line: 1110, column: 36, scope: !522)
!525 = !DILocalVariable(name: "e", arg: 2, scope: !522, file: !413, line: 1110, type: !6)
!526 = !DILocation(line: 1110, column: 49, scope: !522)
!527 = !DILocalVariable(name: "v", arg: 3, scope: !522, file: !413, line: 1110, type: !6)
!528 = !DILocation(line: 1110, column: 62, scope: !522)
!529 = !DILocalVariable(name: "exp", scope: !522, file: !413, line: 1112, type: !6)
!530 = !DILocation(line: 1112, column: 15, scope: !522)
!531 = !DILocation(line: 1112, column: 32, scope: !522)
!532 = !DILocation(line: 1113, column: 5, scope: !522)
!533 = !{i64 2147950866}
!534 = !DILocation(line: 1114, column: 34, scope: !522)
!535 = !DILocation(line: 1114, column: 37, scope: !522)
!536 = !DILocation(line: 1114, column: 58, scope: !522)
!537 = !DILocation(line: 1114, column: 5, scope: !522)
!538 = !DILocation(line: 1117, column: 5, scope: !522)
!539 = !{i64 2147950920}
!540 = !DILocation(line: 1118, column: 12, scope: !522)
!541 = !DILocation(line: 1118, column: 5, scope: !522)
!542 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !413, file: !413, line: 459, type: !543, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!543 = !DISubroutineType(types: !544)
!544 = !{null, !348, !6}
!545 = !DILocalVariable(name: "a", arg: 1, scope: !542, file: !413, line: 459, type: !348)
!546 = !DILocation(line: 459, column: 34, scope: !542)
!547 = !DILocalVariable(name: "v", arg: 2, scope: !542, file: !413, line: 459, type: !6)
!548 = !DILocation(line: 459, column: 47, scope: !542)
!549 = !DILocation(line: 461, column: 5, scope: !542)
!550 = !{i64 2147947182}
!551 = !DILocation(line: 462, column: 23, scope: !542)
!552 = !DILocation(line: 462, column: 26, scope: !542)
!553 = !DILocation(line: 462, column: 30, scope: !542)
!554 = !DILocation(line: 462, column: 5, scope: !542)
!555 = !DILocation(line: 463, column: 5, scope: !542)
!556 = !{i64 2147947228}
!557 = !DILocation(line: 464, column: 1, scope: !542)
!558 = distinct !DISubprogram(name: "semaphore_release", scope: !70, file: !70, line: 88, type: !372, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!559 = !DILocalVariable(name: "s", arg: 1, scope: !558, file: !70, line: 88, type: !374)
!560 = !DILocation(line: 88, column: 32, scope: !558)
!561 = !DILocalVariable(name: "i", arg: 2, scope: !558, file: !70, line: 88, type: !6)
!562 = !DILocation(line: 88, column: 45, scope: !558)
!563 = !DILocation(line: 90, column: 24, scope: !558)
!564 = !DILocation(line: 90, column: 27, scope: !558)
!565 = !DILocation(line: 90, column: 30, scope: !558)
!566 = !DILocation(line: 90, column: 5, scope: !558)
!567 = !DILocation(line: 91, column: 1, scope: !558)
!568 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !345, file: !345, line: 2304, type: !543, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!569 = !DILocalVariable(name: "a", arg: 1, scope: !568, file: !345, line: 2304, type: !348)
!570 = !DILocation(line: 2304, column: 32, scope: !568)
!571 = !DILocalVariable(name: "v", arg: 2, scope: !568, file: !345, line: 2304, type: !6)
!572 = !DILocation(line: 2304, column: 45, scope: !568)
!573 = !DILocation(line: 2306, column: 33, scope: !568)
!574 = !DILocation(line: 2306, column: 36, scope: !568)
!575 = !DILocation(line: 2306, column: 11, scope: !568)
!576 = !DILocation(line: 2307, column: 1, scope: !568)
!577 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !413, file: !413, line: 2431, type: !386, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!578 = !DILocalVariable(name: "a", arg: 1, scope: !577, file: !413, line: 2431, type: !348)
!579 = !DILocation(line: 2431, column: 36, scope: !577)
!580 = !DILocalVariable(name: "v", arg: 2, scope: !577, file: !413, line: 2431, type: !6)
!581 = !DILocation(line: 2431, column: 49, scope: !577)
!582 = !DILocation(line: 2433, column: 5, scope: !577)
!583 = !{i64 2147958126}
!584 = !DILocalVariable(name: "tmp", scope: !577, file: !413, line: 2434, type: !6)
!585 = !DILocation(line: 2434, column: 15, scope: !577)
!586 = !DILocation(line: 2435, column: 10, scope: !577)
!587 = !DILocation(line: 2435, column: 13, scope: !577)
!588 = !DILocation(line: 2435, column: 17, scope: !577)
!589 = !DILocation(line: 2434, column: 32, scope: !577)
!590 = !DILocation(line: 2436, column: 5, scope: !577)
!591 = !{i64 2147958172}
!592 = !DILocation(line: 2437, column: 12, scope: !577)
!593 = !DILocation(line: 2437, column: 5, scope: !577)
