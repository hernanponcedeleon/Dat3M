; ModuleID = '/opt/libvsync/test/spinlock/semaphore.c'
source_filename = "/opt/libvsync/test/spinlock/semaphore.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.semaphore_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !67
@.str = private unnamed_addr constant [25 x i8] c"g_cs_x and g_cs_y differ\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [32 x i8] c"a && \22g_cs_x and g_cs_y differ\22\00", align 1, !dbg !25
@.str.2 = private unnamed_addr constant [60 x i8] c"/opt/libvsync/test/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !30
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !35
@.str.3 = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.4 = private unnamed_addr constant [12 x i8] c"g_cs_x == 2\00", align 1, !dbg !49
@g_semaphore = dso_local global %struct.semaphore_s zeroinitializer, align 4, !dbg !54

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !77 {
  ret void, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !81 {
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !83 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !87, !DIExpression(), !88)
  br label %3, !dbg !89

3:                                                ; preds = %1
  br label %4, !dbg !90

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !92
  br label %6, !dbg !92

6:                                                ; preds = %4
  br label %7, !dbg !94

7:                                                ; preds = %6
  br label %8, !dbg !92

8:                                                ; preds = %7
  br label %9, !dbg !90

9:                                                ; preds = %8
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !96
  %11 = add i32 %10, 1, !dbg !96
  store i32 %11, ptr @g_cs_x, align 4, !dbg !96
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !97
  %13 = add i32 %12, 1, !dbg !97
  store i32 %13, ptr @g_cs_y, align 4, !dbg !97
  ret void, !dbg !98
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !99 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !100, !DIExpression(), !101)
  br label %4, !dbg !102

4:                                                ; preds = %1
  br label %5, !dbg !103

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !105
  br label %7, !dbg !105

7:                                                ; preds = %5
  br label %8, !dbg !107

8:                                                ; preds = %7
  br label %9, !dbg !105

9:                                                ; preds = %8
  br label %10, !dbg !103

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !109, !DIExpression(), !110)
  %11 = load i32, ptr @g_cs_x, align 4, !dbg !111
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !112
  %13 = icmp eq i32 %11, %12, !dbg !113
  %14 = zext i1 %13 to i32, !dbg !113
  store i32 %14, ptr %3, align 4, !dbg !110
  %15 = load i32, ptr %3, align 4, !dbg !114
  %16 = icmp ne i32 %15, 0, !dbg !114
  br i1 %16, label %17, label %19, !dbg !114

17:                                               ; preds = %10
  br i1 true, label %18, label %19, !dbg !117

18:                                               ; preds = %17
  br label %20, !dbg !117

19:                                               ; preds = %17, %10
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !114
  unreachable, !dbg !114

20:                                               ; preds = %18
  ret void, !dbg !118
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !119 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !120
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !120
  %3 = icmp eq i32 %1, %2, !dbg !120
  br i1 %3, label %4, label %5, !dbg !123

4:                                                ; preds = %0
  br label %6, !dbg !123

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 135, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !120
  unreachable, !dbg !120

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !124
  %8 = icmp eq i32 %7, 2, !dbg !124
  br i1 %8, label %9, label %10, !dbg !127

9:                                                ; preds = %6
  br label %11, !dbg !127

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 136, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !124
  unreachable, !dbg !124

11:                                               ; preds = %9
  ret void, !dbg !128
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !129 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !133, !DIExpression(), !139)
  call void @init(), !dbg !140
    #dbg_declare(ptr %3, !141, !DIExpression(), !143)
  store i64 0, ptr %3, align 8, !dbg !143
  br label %6, !dbg !144

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !145
  %8 = icmp ult i64 %7, 2, !dbg !147
  br i1 %8, label %9, label %18, !dbg !148

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !149
  %11 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %10, !dbg !151
  %12 = load i64, ptr %3, align 8, !dbg !152
  %13 = inttoptr i64 %12 to ptr, !dbg !153
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !154
  br label %15, !dbg !155

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !156
  %17 = add i64 %16, 1, !dbg !156
  store i64 %17, ptr %3, align 8, !dbg !156
  br label %6, !dbg !157, !llvm.loop !158

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !161, !DIExpression(), !163)
  store i64 2, ptr %4, align 8, !dbg !163
  br label %19, !dbg !164

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !165
  %21 = icmp ult i64 %20, 3, !dbg !167
  br i1 %21, label %22, label %31, !dbg !168

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !169
  %24 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %23, !dbg !171
  %25 = load i64, ptr %4, align 8, !dbg !172
  %26 = inttoptr i64 %25 to ptr, !dbg !173
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !174
  br label %28, !dbg !175

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !176
  %30 = add i64 %29, 1, !dbg !176
  store i64 %30, ptr %4, align 8, !dbg !176
  br label %19, !dbg !177, !llvm.loop !178

31:                                               ; preds = %19
  call void @post(), !dbg !180
    #dbg_declare(ptr %5, !181, !DIExpression(), !183)
  store i64 0, ptr %5, align 8, !dbg !183
  br label %32, !dbg !184

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !185
  %34 = icmp ult i64 %33, 3, !dbg !187
  br i1 %34, label %35, label %43, !dbg !188

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !189
  %37 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %36, !dbg !191
  %38 = load i64, ptr %37, align 8, !dbg !191
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !192
  br label %40, !dbg !193

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !194
  %42 = add i64 %41, 1, !dbg !194
  store i64 %42, ptr %5, align 8, !dbg !194
  br label %32, !dbg !195, !llvm.loop !196

43:                                               ; preds = %32
  call void @check(), !dbg !198
  call void @fini(), !dbg !199
  ret i32 0, !dbg !200
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !201 {
  call void @semaphore_init(ptr noundef @g_semaphore, i32 noundef 3), !dbg !202
  ret void, !dbg !203
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !204 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
    #dbg_declare(ptr %3, !209, !DIExpression(), !210)
  %4 = load ptr, ptr %2, align 8, !dbg !211
  %5 = ptrtoint ptr %4 to i64, !dbg !212
  %6 = trunc i64 %5 to i32, !dbg !213
  store i32 %6, ptr %3, align 4, !dbg !210
  %7 = load i32, ptr %3, align 4, !dbg !214
  call void @writer_acquire(i32 noundef %7), !dbg !215
  %8 = load i32, ptr %3, align 4, !dbg !216
  call void @writer_cs(i32 noundef %8), !dbg !217
  %9 = load i32, ptr %3, align 4, !dbg !218
  call void @writer_release(i32 noundef %9), !dbg !219
  ret ptr null, !dbg !220
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !221 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !222, !DIExpression(), !223)
    #dbg_declare(ptr %3, !224, !DIExpression(), !225)
  %4 = load ptr, ptr %2, align 8, !dbg !226
  %5 = ptrtoint ptr %4 to i64, !dbg !227
  %6 = trunc i64 %5 to i32, !dbg !228
  store i32 %6, ptr %3, align 4, !dbg !225
  %7 = load i32, ptr %3, align 4, !dbg !229
  call void @reader_acquire(i32 noundef %7), !dbg !230
  %8 = load i32, ptr %3, align 4, !dbg !231
  call void @reader_cs(i32 noundef %8), !dbg !232
  %9 = load i32, ptr %3, align 4, !dbg !233
  call void @reader_release(i32 noundef %9), !dbg !234
  ret ptr null, !dbg !235
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_init(ptr noundef %0, i32 noundef %1) #0 !dbg !236 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !242, !DIExpression(), !243)
  %5 = load ptr, ptr %3, align 8, !dbg !244
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !245
  %7 = load i32, ptr %4, align 4, !dbg !246
  call void @vatomic32_write(ptr noundef %6, i32 noundef %7), !dbg !247
  ret void, !dbg !248
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !249 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !250, !DIExpression(), !251)
  br label %3, !dbg !252

3:                                                ; preds = %1
  br label %4, !dbg !253

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !255
  br label %6, !dbg !255

6:                                                ; preds = %4
  br label %7, !dbg !257

7:                                                ; preds = %6
  br label %8, !dbg !255

8:                                                ; preds = %7
  br label %9, !dbg !253

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 3), !dbg !259
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !261 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !262, !DIExpression(), !263)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !264, !DIExpression(), !265)
  %5 = load ptr, ptr %3, align 8, !dbg !266
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !267
  %7 = load i32, ptr %4, align 4, !dbg !268
  %8 = load i32, ptr %4, align 4, !dbg !269
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !270
  ret void, !dbg !271
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !272 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !273, !DIExpression(), !274)
  br label %3, !dbg !275

3:                                                ; preds = %1
  br label %4, !dbg !276

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !278
  br label %6, !dbg !278

6:                                                ; preds = %4
  br label %7, !dbg !280

7:                                                ; preds = %6
  br label %8, !dbg !278

8:                                                ; preds = %7
  br label %9, !dbg !276

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 3), !dbg !282
  ret void, !dbg !283
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !284 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !285, !DIExpression(), !286)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !287, !DIExpression(), !288)
  %5 = load ptr, ptr %3, align 8, !dbg !289
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !290
  %7 = load i32, ptr %4, align 4, !dbg !291
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !292
  ret void, !dbg !293
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !294 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !295, !DIExpression(), !296)
  br label %3, !dbg !297

3:                                                ; preds = %1
  br label %4, !dbg !298

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !300
  br label %6, !dbg !300

6:                                                ; preds = %4
  br label %7, !dbg !302

7:                                                ; preds = %6
  br label %8, !dbg !300

8:                                                ; preds = %7
  br label %9, !dbg !298

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 1), !dbg !304
  ret void, !dbg !305
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !306 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !307, !DIExpression(), !308)
  br label %3, !dbg !309

3:                                                ; preds = %1
  br label %4, !dbg !310

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !312
  br label %6, !dbg !312

6:                                                ; preds = %4
  br label %7, !dbg !314

7:                                                ; preds = %6
  br label %8, !dbg !312

8:                                                ; preds = %7
  br label %9, !dbg !310

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 1), !dbg !316
  ret void, !dbg !317
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !318 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !323, !DIExpression(), !324)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !325, !DIExpression(), !326)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !327, !srcloc !328
  %6 = load ptr, ptr %3, align 8, !dbg !329
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !330
  %8 = load i32, ptr %4, align 4, !dbg !331
  store i32 %8, ptr %5, align 4, !dbg !332
  %9 = load i32, ptr %5, align 4, !dbg !332
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !332
  call void asm sideeffect "", "~{memory}"() #5, !dbg !333, !srcloc !334
  ret void, !dbg !335
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !336 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !340, !DIExpression(), !341)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !342, !DIExpression(), !343)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !344, !DIExpression(), !345)
    #dbg_declare(ptr %7, !346, !DIExpression(), !347)
  store i32 0, ptr %7, align 4, !dbg !347
    #dbg_declare(ptr %8, !348, !DIExpression(), !349)
  %9 = load ptr, ptr %4, align 8, !dbg !350
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !351
  store i32 %10, ptr %8, align 4, !dbg !349
  br label %11, !dbg !352

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !353
  store i32 %12, ptr %7, align 4, !dbg !355
  br label %13, !dbg !356

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !357
  %15 = load i32, ptr %5, align 4, !dbg !358
  %16 = icmp uge i32 %14, %15, !dbg !359
  %17 = xor i1 %16, true, !dbg !360
  br i1 %17, label %18, label %22, !dbg !356

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 8, !dbg !361
  %20 = load i32, ptr %7, align 4, !dbg !363
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !364
  store i32 %21, ptr %7, align 4, !dbg !365
  br label %13, !dbg !356, !llvm.loop !366

22:                                               ; preds = %13
  br label %23, !dbg !368

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 8, !dbg !369
  %25 = load i32, ptr %7, align 4, !dbg !370
  %26 = load i32, ptr %7, align 4, !dbg !371
  %27 = load i32, ptr %6, align 4, !dbg !372
  %28 = sub i32 %26, %27, !dbg !373
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !374
  store i32 %29, ptr %8, align 4, !dbg !375
  %30 = load i32, ptr %7, align 4, !dbg !376
  %31 = icmp ne i32 %29, %30, !dbg !377
  br i1 %31, label %11, label %32, !dbg !368, !llvm.loop !378

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !380
  ret i32 %33, !dbg !381
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !382 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !387, !DIExpression(), !388)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !389, !srcloc !390
    #dbg_declare(ptr %3, !391, !DIExpression(), !392)
  %5 = load ptr, ptr %2, align 8, !dbg !393
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !394
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !395
  store i32 %7, ptr %4, align 4, !dbg !395
  %8 = load i32, ptr %4, align 4, !dbg !395
  store i32 %8, ptr %3, align 4, !dbg !392
  call void asm sideeffect "", "~{memory}"() #5, !dbg !396, !srcloc !397
  %9 = load i32, ptr %3, align 4, !dbg !398
  ret i32 %9, !dbg !399
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !400 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !403, !DIExpression(), !404)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !405, !DIExpression(), !406)
    #dbg_declare(ptr %5, !407, !DIExpression(), !408)
  store i32 0, ptr %5, align 4, !dbg !408
    #dbg_declare(ptr %6, !409, !DIExpression(), !411)
  store i32 0, ptr %6, align 4, !dbg !411
  br label %7, !dbg !411

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 8, !dbg !412
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !412
  store i32 %9, ptr %5, align 4, !dbg !412
  %10 = load i32, ptr %5, align 4, !dbg !412
  %11 = load i32, ptr %4, align 4, !dbg !412
  %12 = icmp eq i32 %10, %11, !dbg !412
  %13 = zext i1 %12 to i32, !dbg !412
  store i32 %13, ptr %6, align 4, !dbg !412
  %14 = load i32, ptr %6, align 4, !dbg !412
  %15 = icmp ne i32 %14, 0, !dbg !411
  br i1 %15, label %16, label %19, !dbg !411

16:                                               ; preds = %7
  br label %17, !dbg !414

17:                                               ; preds = %16
  br label %18, !dbg !416

18:                                               ; preds = %17
  br label %7, !dbg !412, !llvm.loop !418

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !420
  ret i32 %20, !dbg !421
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !422 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !423, !DIExpression(), !424)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !425, !DIExpression(), !426)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !427, !DIExpression(), !428)
    #dbg_declare(ptr %7, !429, !DIExpression(), !430)
  %10 = load i32, ptr %5, align 4, !dbg !431
  store i32 %10, ptr %7, align 4, !dbg !430
  call void asm sideeffect "", "~{memory}"() #5, !dbg !432, !srcloc !433
  %11 = load ptr, ptr %4, align 8, !dbg !434
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !435
  %13 = load i32, ptr %6, align 4, !dbg !436
  store i32 %13, ptr %8, align 4, !dbg !437
  %14 = load i32, ptr %7, align 4, !dbg !437
  %15 = load i32, ptr %8, align 4, !dbg !437
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !437
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !437
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !437
  br i1 %18, label %20, label %19, !dbg !437

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !437
  br label %20, !dbg !437

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !437
  store i8 %21, ptr %9, align 1, !dbg !437
  %22 = load i8, ptr %9, align 1, !dbg !437
  %23 = trunc i8 %22 to i1, !dbg !437
  call void asm sideeffect "", "~{memory}"() #5, !dbg !438, !srcloc !439
  %24 = load i32, ptr %7, align 4, !dbg !440
  ret i32 %24, !dbg !441
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !442 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !443, !DIExpression(), !444)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !445, !DIExpression(), !446)
  %5 = load ptr, ptr %3, align 8, !dbg !447
  %6 = load i32, ptr %4, align 4, !dbg !448
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !449
  ret void, !dbg !450
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !451 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !454, !DIExpression(), !455)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !456, !DIExpression(), !457)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !458, !srcloc !459
    #dbg_declare(ptr %5, !460, !DIExpression(), !461)
  %8 = load ptr, ptr %3, align 8, !dbg !462
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !463
  %10 = load i32, ptr %4, align 4, !dbg !464
  store i32 %10, ptr %6, align 4, !dbg !465
  %11 = load i32, ptr %6, align 4, !dbg !465
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !465
  store i32 %12, ptr %7, align 4, !dbg !465
  %13 = load i32, ptr %7, align 4, !dbg !465
  store i32 %13, ptr %5, align 4, !dbg !461
  call void asm sideeffect "", "~{memory}"() #5, !dbg !466, !srcloc !467
  %14 = load i32, ptr %5, align 4, !dbg !468
  ret i32 %14, !dbg !469
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!69, !70, !71, !72, !73, !74, !75}
!llvm.ident = !{!76}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 115, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/semaphore.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 79, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !35, !41, !46, !49, !54, !0, !67}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 130, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 200, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 25)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 130, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 256, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 32)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 130, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 480, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 60)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !20, line: 130, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 208, elements: !39)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!39 = !{!40}
!40 = !DISubrange(count: 26)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !20, line: 135, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 17)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !20, line: 135, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !44)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !20, line: 136, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 12)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "g_semaphore", scope: !2, file: !56, line: 20, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/semaphore.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "semaphore_t", file: !58, line: 23, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/semaphore.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bacec207ec49ce6e19e7aeaabf30f612")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "semaphore_s", file: !58, line: 21, size: 32, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !59, file: !58, line: 22, baseType: !62, size: 32, align: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !63, line: 35, baseType: !64)
!63 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !63, line: 33, size: 32, align: 32, elements: !65)
!65 = !{!66}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !64, file: !63, line: 34, baseType: !6, size: 32)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 116, type: !6, isLocal: true, isDefinition: true)
!69 = !{i32 7, !"Dwarf Version", i32 5}
!70 = !{i32 2, !"Debug Info Version", i32 3}
!71 = !{i32 1, !"wchar_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 7, !"frame-pointer", i32 1}
!76 = !{!"Debian clang version 19.1.7 (3+b1)"}
!77 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 68, type: !78, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DISubroutineType(types: !79)
!79 = !{null}
!80 = !DILocation(line: 70, column: 1, scope: !77)
!81 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 77, type: !78, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!82 = !DILocation(line: 79, column: 1, scope: !81)
!83 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 119, type: !84, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!84 = !DISubroutineType(types: !85)
!85 = !{null, !6}
!86 = !{}
!87 = !DILocalVariable(name: "tid", arg: 1, scope: !83, file: !20, line: 119, type: !6)
!88 = !DILocation(line: 119, column: 21, scope: !83)
!89 = !DILocation(line: 121, column: 5, scope: !83)
!90 = !DILocation(line: 121, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !83, file: !20, line: 121, column: 5)
!92 = !DILocation(line: 121, column: 5, scope: !93)
!93 = distinct !DILexicalBlock(scope: !91, file: !20, line: 121, column: 5)
!94 = !DILocation(line: 121, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !93, file: !20, line: 121, column: 5)
!96 = !DILocation(line: 122, column: 11, scope: !83)
!97 = !DILocation(line: 123, column: 11, scope: !83)
!98 = !DILocation(line: 124, column: 1, scope: !83)
!99 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 126, type: !84, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!100 = !DILocalVariable(name: "tid", arg: 1, scope: !99, file: !20, line: 126, type: !6)
!101 = !DILocation(line: 126, column: 21, scope: !99)
!102 = !DILocation(line: 128, column: 5, scope: !99)
!103 = !DILocation(line: 128, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !99, file: !20, line: 128, column: 5)
!105 = !DILocation(line: 128, column: 5, scope: !106)
!106 = distinct !DILexicalBlock(scope: !104, file: !20, line: 128, column: 5)
!107 = !DILocation(line: 128, column: 5, scope: !108)
!108 = distinct !DILexicalBlock(scope: !106, file: !20, line: 128, column: 5)
!109 = !DILocalVariable(name: "a", scope: !99, file: !20, line: 129, type: !12)
!110 = !DILocation(line: 129, column: 14, scope: !99)
!111 = !DILocation(line: 129, column: 19, scope: !99)
!112 = !DILocation(line: 129, column: 29, scope: !99)
!113 = !DILocation(line: 129, column: 26, scope: !99)
!114 = !DILocation(line: 130, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !20, line: 130, column: 5)
!116 = distinct !DILexicalBlock(scope: !99, file: !20, line: 130, column: 5)
!117 = !DILocation(line: 130, column: 5, scope: !116)
!118 = !DILocation(line: 131, column: 1, scope: !99)
!119 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 133, type: !78, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!120 = !DILocation(line: 135, column: 5, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !20, line: 135, column: 5)
!122 = distinct !DILexicalBlock(scope: !119, file: !20, line: 135, column: 5)
!123 = !DILocation(line: 135, column: 5, scope: !122)
!124 = !DILocation(line: 136, column: 5, scope: !125)
!125 = distinct !DILexicalBlock(scope: !126, file: !20, line: 136, column: 5)
!126 = distinct !DILexicalBlock(scope: !119, file: !20, line: 136, column: 5)
!127 = !DILocation(line: 136, column: 5, scope: !126)
!128 = !DILocation(line: 137, column: 1, scope: !119)
!129 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 162, type: !130, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!130 = !DISubroutineType(types: !131)
!131 = !{!132}
!132 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!133 = !DILocalVariable(name: "t", scope: !129, file: !20, line: 164, type: !134)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !135, size: 192, elements: !137)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !136, line: 27, baseType: !16)
!136 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!137 = !{!138}
!138 = !DISubrange(count: 3)
!139 = !DILocation(line: 164, column: 15, scope: !129)
!140 = !DILocation(line: 171, column: 5, scope: !129)
!141 = !DILocalVariable(name: "i", scope: !142, file: !20, line: 173, type: !13)
!142 = distinct !DILexicalBlock(scope: !129, file: !20, line: 173, column: 5)
!143 = !DILocation(line: 173, column: 21, scope: !142)
!144 = !DILocation(line: 173, column: 10, scope: !142)
!145 = !DILocation(line: 173, column: 28, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !20, line: 173, column: 5)
!147 = !DILocation(line: 173, column: 30, scope: !146)
!148 = !DILocation(line: 173, column: 5, scope: !142)
!149 = !DILocation(line: 174, column: 33, scope: !150)
!150 = distinct !DILexicalBlock(scope: !146, file: !20, line: 173, column: 47)
!151 = !DILocation(line: 174, column: 31, scope: !150)
!152 = !DILocation(line: 174, column: 56, scope: !150)
!153 = !DILocation(line: 174, column: 48, scope: !150)
!154 = !DILocation(line: 174, column: 15, scope: !150)
!155 = !DILocation(line: 175, column: 5, scope: !150)
!156 = !DILocation(line: 173, column: 43, scope: !146)
!157 = !DILocation(line: 173, column: 5, scope: !146)
!158 = distinct !{!158, !148, !159, !160}
!159 = !DILocation(line: 175, column: 5, scope: !142)
!160 = !{!"llvm.loop.mustprogress"}
!161 = !DILocalVariable(name: "i", scope: !162, file: !20, line: 177, type: !13)
!162 = distinct !DILexicalBlock(scope: !129, file: !20, line: 177, column: 5)
!163 = !DILocation(line: 177, column: 21, scope: !162)
!164 = !DILocation(line: 177, column: 10, scope: !162)
!165 = !DILocation(line: 177, column: 35, scope: !166)
!166 = distinct !DILexicalBlock(scope: !162, file: !20, line: 177, column: 5)
!167 = !DILocation(line: 177, column: 37, scope: !166)
!168 = !DILocation(line: 177, column: 5, scope: !162)
!169 = !DILocation(line: 178, column: 33, scope: !170)
!170 = distinct !DILexicalBlock(scope: !166, file: !20, line: 177, column: 54)
!171 = !DILocation(line: 178, column: 31, scope: !170)
!172 = !DILocation(line: 178, column: 56, scope: !170)
!173 = !DILocation(line: 178, column: 48, scope: !170)
!174 = !DILocation(line: 178, column: 15, scope: !170)
!175 = !DILocation(line: 179, column: 5, scope: !170)
!176 = !DILocation(line: 177, column: 50, scope: !166)
!177 = !DILocation(line: 177, column: 5, scope: !166)
!178 = distinct !{!178, !168, !179, !160}
!179 = !DILocation(line: 179, column: 5, scope: !162)
!180 = !DILocation(line: 181, column: 5, scope: !129)
!181 = !DILocalVariable(name: "i", scope: !182, file: !20, line: 183, type: !13)
!182 = distinct !DILexicalBlock(scope: !129, file: !20, line: 183, column: 5)
!183 = !DILocation(line: 183, column: 21, scope: !182)
!184 = !DILocation(line: 183, column: 10, scope: !182)
!185 = !DILocation(line: 183, column: 28, scope: !186)
!186 = distinct !DILexicalBlock(scope: !182, file: !20, line: 183, column: 5)
!187 = !DILocation(line: 183, column: 30, scope: !186)
!188 = !DILocation(line: 183, column: 5, scope: !182)
!189 = !DILocation(line: 184, column: 30, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !20, line: 183, column: 47)
!191 = !DILocation(line: 184, column: 28, scope: !190)
!192 = !DILocation(line: 184, column: 15, scope: !190)
!193 = !DILocation(line: 185, column: 5, scope: !190)
!194 = !DILocation(line: 183, column: 43, scope: !186)
!195 = !DILocation(line: 183, column: 5, scope: !186)
!196 = distinct !{!196, !188, !197, !160}
!197 = !DILocation(line: 185, column: 5, scope: !182)
!198 = !DILocation(line: 192, column: 5, scope: !129)
!199 = !DILocation(line: 193, column: 5, scope: !129)
!200 = !DILocation(line: 195, column: 5, scope: !129)
!201 = distinct !DISubprogram(name: "init", scope: !56, file: !56, line: 24, type: !78, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!202 = !DILocation(line: 26, column: 5, scope: !201)
!203 = !DILocation(line: 27, column: 1, scope: !201)
!204 = distinct !DISubprogram(name: "writer", scope: !20, file: !20, line: 141, type: !205, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!205 = !DISubroutineType(types: !206)
!206 = !{!5, !5}
!207 = !DILocalVariable(name: "arg", arg: 1, scope: !204, file: !20, line: 141, type: !5)
!208 = !DILocation(line: 141, column: 14, scope: !204)
!209 = !DILocalVariable(name: "tid", scope: !204, file: !20, line: 143, type: !6)
!210 = !DILocation(line: 143, column: 15, scope: !204)
!211 = !DILocation(line: 143, column: 44, scope: !204)
!212 = !DILocation(line: 143, column: 32, scope: !204)
!213 = !DILocation(line: 143, column: 21, scope: !204)
!214 = !DILocation(line: 144, column: 20, scope: !204)
!215 = !DILocation(line: 144, column: 5, scope: !204)
!216 = !DILocation(line: 145, column: 15, scope: !204)
!217 = !DILocation(line: 145, column: 5, scope: !204)
!218 = !DILocation(line: 146, column: 20, scope: !204)
!219 = !DILocation(line: 146, column: 5, scope: !204)
!220 = !DILocation(line: 147, column: 5, scope: !204)
!221 = distinct !DISubprogram(name: "reader", scope: !20, file: !20, line: 151, type: !205, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!222 = !DILocalVariable(name: "arg", arg: 1, scope: !221, file: !20, line: 151, type: !5)
!223 = !DILocation(line: 151, column: 14, scope: !221)
!224 = !DILocalVariable(name: "tid", scope: !221, file: !20, line: 153, type: !6)
!225 = !DILocation(line: 153, column: 15, scope: !221)
!226 = !DILocation(line: 153, column: 44, scope: !221)
!227 = !DILocation(line: 153, column: 32, scope: !221)
!228 = !DILocation(line: 153, column: 21, scope: !221)
!229 = !DILocation(line: 154, column: 20, scope: !221)
!230 = !DILocation(line: 154, column: 5, scope: !221)
!231 = !DILocation(line: 155, column: 15, scope: !221)
!232 = !DILocation(line: 155, column: 5, scope: !221)
!233 = !DILocation(line: 156, column: 20, scope: !221)
!234 = !DILocation(line: 156, column: 5, scope: !221)
!235 = !DILocation(line: 158, column: 5, scope: !221)
!236 = distinct !DISubprogram(name: "semaphore_init", scope: !58, file: !58, line: 40, type: !237, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!237 = !DISubroutineType(types: !238)
!238 = !{null, !239, !6}
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!240 = !DILocalVariable(name: "s", arg: 1, scope: !236, file: !58, line: 40, type: !239)
!241 = !DILocation(line: 40, column: 29, scope: !236)
!242 = !DILocalVariable(name: "n", arg: 2, scope: !236, file: !58, line: 40, type: !6)
!243 = !DILocation(line: 40, column: 42, scope: !236)
!244 = !DILocation(line: 42, column: 22, scope: !236)
!245 = !DILocation(line: 42, column: 25, scope: !236)
!246 = !DILocation(line: 42, column: 28, scope: !236)
!247 = !DILocation(line: 42, column: 5, scope: !236)
!248 = !DILocation(line: 43, column: 1, scope: !236)
!249 = distinct !DISubprogram(name: "writer_acquire", scope: !56, file: !56, line: 30, type: !84, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!250 = !DILocalVariable(name: "tid", arg: 1, scope: !249, file: !56, line: 30, type: !6)
!251 = !DILocation(line: 30, column: 26, scope: !249)
!252 = !DILocation(line: 32, column: 5, scope: !249)
!253 = !DILocation(line: 32, column: 5, scope: !254)
!254 = distinct !DILexicalBlock(scope: !249, file: !56, line: 32, column: 5)
!255 = !DILocation(line: 32, column: 5, scope: !256)
!256 = distinct !DILexicalBlock(scope: !254, file: !56, line: 32, column: 5)
!257 = !DILocation(line: 32, column: 5, scope: !258)
!258 = distinct !DILexicalBlock(scope: !256, file: !56, line: 32, column: 5)
!259 = !DILocation(line: 33, column: 5, scope: !249)
!260 = !DILocation(line: 34, column: 1, scope: !249)
!261 = distinct !DISubprogram(name: "semaphore_acquire", scope: !58, file: !58, line: 55, type: !237, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!262 = !DILocalVariable(name: "s", arg: 1, scope: !261, file: !58, line: 55, type: !239)
!263 = !DILocation(line: 55, column: 32, scope: !261)
!264 = !DILocalVariable(name: "i", arg: 2, scope: !261, file: !58, line: 55, type: !6)
!265 = !DILocation(line: 55, column: 45, scope: !261)
!266 = !DILocation(line: 60, column: 33, scope: !261)
!267 = !DILocation(line: 60, column: 36, scope: !261)
!268 = !DILocation(line: 60, column: 39, scope: !261)
!269 = !DILocation(line: 60, column: 42, scope: !261)
!270 = !DILocation(line: 60, column: 5, scope: !261)
!271 = !DILocation(line: 61, column: 1, scope: !261)
!272 = distinct !DISubprogram(name: "writer_release", scope: !56, file: !56, line: 37, type: !84, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!273 = !DILocalVariable(name: "tid", arg: 1, scope: !272, file: !56, line: 37, type: !6)
!274 = !DILocation(line: 37, column: 26, scope: !272)
!275 = !DILocation(line: 39, column: 5, scope: !272)
!276 = !DILocation(line: 39, column: 5, scope: !277)
!277 = distinct !DILexicalBlock(scope: !272, file: !56, line: 39, column: 5)
!278 = !DILocation(line: 39, column: 5, scope: !279)
!279 = distinct !DILexicalBlock(scope: !277, file: !56, line: 39, column: 5)
!280 = !DILocation(line: 39, column: 5, scope: !281)
!281 = distinct !DILexicalBlock(scope: !279, file: !56, line: 39, column: 5)
!282 = !DILocation(line: 40, column: 5, scope: !272)
!283 = !DILocation(line: 41, column: 1, scope: !272)
!284 = distinct !DISubprogram(name: "semaphore_release", scope: !58, file: !58, line: 88, type: !237, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!285 = !DILocalVariable(name: "s", arg: 1, scope: !284, file: !58, line: 88, type: !239)
!286 = !DILocation(line: 88, column: 32, scope: !284)
!287 = !DILocalVariable(name: "i", arg: 2, scope: !284, file: !58, line: 88, type: !6)
!288 = !DILocation(line: 88, column: 45, scope: !284)
!289 = !DILocation(line: 90, column: 24, scope: !284)
!290 = !DILocation(line: 90, column: 27, scope: !284)
!291 = !DILocation(line: 90, column: 30, scope: !284)
!292 = !DILocation(line: 90, column: 5, scope: !284)
!293 = !DILocation(line: 91, column: 1, scope: !284)
!294 = distinct !DISubprogram(name: "reader_acquire", scope: !56, file: !56, line: 43, type: !84, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!295 = !DILocalVariable(name: "tid", arg: 1, scope: !294, file: !56, line: 43, type: !6)
!296 = !DILocation(line: 43, column: 26, scope: !294)
!297 = !DILocation(line: 45, column: 5, scope: !294)
!298 = !DILocation(line: 45, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !294, file: !56, line: 45, column: 5)
!300 = !DILocation(line: 45, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !299, file: !56, line: 45, column: 5)
!302 = !DILocation(line: 45, column: 5, scope: !303)
!303 = distinct !DILexicalBlock(scope: !301, file: !56, line: 45, column: 5)
!304 = !DILocation(line: 46, column: 5, scope: !294)
!305 = !DILocation(line: 47, column: 1, scope: !294)
!306 = distinct !DISubprogram(name: "reader_release", scope: !56, file: !56, line: 50, type: !84, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!307 = !DILocalVariable(name: "tid", arg: 1, scope: !306, file: !56, line: 50, type: !6)
!308 = !DILocation(line: 50, column: 26, scope: !306)
!309 = !DILocation(line: 52, column: 5, scope: !306)
!310 = !DILocation(line: 52, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !306, file: !56, line: 52, column: 5)
!312 = !DILocation(line: 52, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !311, file: !56, line: 52, column: 5)
!314 = !DILocation(line: 52, column: 5, scope: !315)
!315 = distinct !DILexicalBlock(scope: !313, file: !56, line: 52, column: 5)
!316 = !DILocation(line: 53, column: 5, scope: !306)
!317 = !DILocation(line: 54, column: 1, scope: !306)
!318 = distinct !DISubprogram(name: "vatomic32_write", scope: !319, file: !319, line: 415, type: !320, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!319 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!320 = !DISubroutineType(types: !321)
!321 = !{null, !322, !6}
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!323 = !DILocalVariable(name: "a", arg: 1, scope: !318, file: !319, line: 415, type: !322)
!324 = !DILocation(line: 415, column: 30, scope: !318)
!325 = !DILocalVariable(name: "v", arg: 2, scope: !318, file: !319, line: 415, type: !6)
!326 = !DILocation(line: 415, column: 43, scope: !318)
!327 = !DILocation(line: 417, column: 5, scope: !318)
!328 = !{i64 2147947389}
!329 = !DILocation(line: 418, column: 23, scope: !318)
!330 = !DILocation(line: 418, column: 26, scope: !318)
!331 = !DILocation(line: 418, column: 30, scope: !318)
!332 = !DILocation(line: 418, column: 5, scope: !318)
!333 = !DILocation(line: 419, column: 5, scope: !318)
!334 = !{i64 2147947429}
!335 = !DILocation(line: 420, column: 1, scope: !318)
!336 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !337, file: !337, line: 5445, type: !338, scopeLine: 5446, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!337 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!338 = !DISubroutineType(types: !339)
!339 = !{!6, !322, !6, !6}
!340 = !DILocalVariable(name: "a", arg: 1, scope: !336, file: !337, line: 5445, type: !322)
!341 = !DILocation(line: 5445, column: 41, scope: !336)
!342 = !DILocalVariable(name: "c", arg: 2, scope: !336, file: !337, line: 5445, type: !6)
!343 = !DILocation(line: 5445, column: 54, scope: !336)
!344 = !DILocalVariable(name: "v", arg: 3, scope: !336, file: !337, line: 5445, type: !6)
!345 = !DILocation(line: 5445, column: 67, scope: !336)
!346 = !DILocalVariable(name: "cur", scope: !336, file: !337, line: 5447, type: !6)
!347 = !DILocation(line: 5447, column: 15, scope: !336)
!348 = !DILocalVariable(name: "old", scope: !336, file: !337, line: 5448, type: !6)
!349 = !DILocation(line: 5448, column: 15, scope: !336)
!350 = !DILocation(line: 5448, column: 40, scope: !336)
!351 = !DILocation(line: 5448, column: 21, scope: !336)
!352 = !DILocation(line: 5449, column: 5, scope: !336)
!353 = !DILocation(line: 5450, column: 15, scope: !354)
!354 = distinct !DILexicalBlock(scope: !336, file: !337, line: 5449, column: 8)
!355 = !DILocation(line: 5450, column: 13, scope: !354)
!356 = !DILocation(line: 5451, column: 9, scope: !354)
!357 = !DILocation(line: 5451, column: 18, scope: !354)
!358 = !DILocation(line: 5451, column: 25, scope: !354)
!359 = !DILocation(line: 5451, column: 22, scope: !354)
!360 = !DILocation(line: 5451, column: 16, scope: !354)
!361 = !DILocation(line: 5452, column: 43, scope: !362)
!362 = distinct !DILexicalBlock(scope: !354, file: !337, line: 5451, column: 29)
!363 = !DILocation(line: 5452, column: 46, scope: !362)
!364 = !DILocation(line: 5452, column: 19, scope: !362)
!365 = !DILocation(line: 5452, column: 17, scope: !362)
!366 = distinct !{!366, !356, !367, !160}
!367 = !DILocation(line: 5453, column: 9, scope: !354)
!368 = !DILocation(line: 5454, column: 5, scope: !354)
!369 = !DILocation(line: 5454, column: 43, scope: !336)
!370 = !DILocation(line: 5454, column: 46, scope: !336)
!371 = !DILocation(line: 5454, column: 51, scope: !336)
!372 = !DILocation(line: 5454, column: 57, scope: !336)
!373 = !DILocation(line: 5454, column: 55, scope: !336)
!374 = !DILocation(line: 5454, column: 21, scope: !336)
!375 = !DILocation(line: 5454, column: 19, scope: !336)
!376 = !DILocation(line: 5454, column: 64, scope: !336)
!377 = !DILocation(line: 5454, column: 61, scope: !336)
!378 = distinct !{!378, !352, !379, !160}
!379 = !DILocation(line: 5454, column: 67, scope: !336)
!380 = !DILocation(line: 5455, column: 12, scope: !336)
!381 = !DILocation(line: 5455, column: 5, scope: !336)
!382 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !319, file: !319, line: 193, type: !383, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!383 = !DISubroutineType(types: !384)
!384 = !{!6, !385}
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !386, size: 64)
!386 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !62)
!387 = !DILocalVariable(name: "a", arg: 1, scope: !382, file: !319, line: 193, type: !385)
!388 = !DILocation(line: 193, column: 39, scope: !382)
!389 = !DILocation(line: 195, column: 5, scope: !382)
!390 = !{i64 2147946141}
!391 = !DILocalVariable(name: "tmp", scope: !382, file: !319, line: 196, type: !6)
!392 = !DILocation(line: 196, column: 15, scope: !382)
!393 = !DILocation(line: 196, column: 49, scope: !382)
!394 = !DILocation(line: 196, column: 52, scope: !382)
!395 = !DILocation(line: 196, column: 32, scope: !382)
!396 = !DILocation(line: 197, column: 5, scope: !382)
!397 = !{i64 2147946181}
!398 = !DILocation(line: 198, column: 12, scope: !382)
!399 = !DILocation(line: 198, column: 5, scope: !382)
!400 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !337, file: !337, line: 4268, type: !401, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!401 = !DISubroutineType(types: !402)
!402 = !{!6, !385, !6}
!403 = !DILocalVariable(name: "a", arg: 1, scope: !400, file: !337, line: 4268, type: !385)
!404 = !DILocation(line: 4268, column: 44, scope: !400)
!405 = !DILocalVariable(name: "c", arg: 2, scope: !400, file: !337, line: 4268, type: !6)
!406 = !DILocation(line: 4268, column: 57, scope: !400)
!407 = !DILocalVariable(name: "cur", scope: !400, file: !337, line: 4270, type: !6)
!408 = !DILocation(line: 4270, column: 15, scope: !400)
!409 = !DILocalVariable(name: "tmp", scope: !410, file: !337, line: 4271, type: !132)
!410 = distinct !DILexicalBlock(scope: !400, file: !337, line: 4271, column: 5)
!411 = !DILocation(line: 4271, column: 5, scope: !410)
!412 = !DILocation(line: 4271, column: 5, scope: !413)
!413 = distinct !DILexicalBlock(scope: !410, file: !337, line: 4271, column: 5)
!414 = !DILocation(line: 4272, column: 9, scope: !415)
!415 = distinct !DILexicalBlock(scope: !413, file: !337, line: 4271, column: 59)
!416 = !DILocation(line: 4272, column: 9, scope: !417)
!417 = distinct !DILexicalBlock(scope: !415, file: !337, line: 4272, column: 9)
!418 = distinct !{!418, !411, !419, !160}
!419 = !DILocation(line: 4273, column: 5, scope: !410)
!420 = !DILocation(line: 4274, column: 12, scope: !400)
!421 = !DILocation(line: 4274, column: 5, scope: !400)
!422 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !319, file: !319, line: 1083, type: !338, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!423 = !DILocalVariable(name: "a", arg: 1, scope: !422, file: !319, line: 1083, type: !322)
!424 = !DILocation(line: 1083, column: 36, scope: !422)
!425 = !DILocalVariable(name: "e", arg: 2, scope: !422, file: !319, line: 1083, type: !6)
!426 = !DILocation(line: 1083, column: 49, scope: !422)
!427 = !DILocalVariable(name: "v", arg: 3, scope: !422, file: !319, line: 1083, type: !6)
!428 = !DILocation(line: 1083, column: 62, scope: !422)
!429 = !DILocalVariable(name: "exp", scope: !422, file: !319, line: 1085, type: !6)
!430 = !DILocation(line: 1085, column: 15, scope: !422)
!431 = !DILocation(line: 1085, column: 32, scope: !422)
!432 = !DILocation(line: 1086, column: 5, scope: !422)
!433 = !{i64 2147950917}
!434 = !DILocation(line: 1087, column: 34, scope: !422)
!435 = !DILocation(line: 1087, column: 37, scope: !422)
!436 = !DILocation(line: 1087, column: 58, scope: !422)
!437 = !DILocation(line: 1087, column: 5, scope: !422)
!438 = !DILocation(line: 1089, column: 5, scope: !422)
!439 = !{i64 2147950959}
!440 = !DILocation(line: 1090, column: 12, scope: !422)
!441 = !DILocation(line: 1090, column: 5, scope: !422)
!442 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !337, file: !337, line: 2304, type: !320, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!443 = !DILocalVariable(name: "a", arg: 1, scope: !442, file: !337, line: 2304, type: !322)
!444 = !DILocation(line: 2304, column: 32, scope: !442)
!445 = !DILocalVariable(name: "v", arg: 2, scope: !442, file: !337, line: 2304, type: !6)
!446 = !DILocation(line: 2304, column: 45, scope: !442)
!447 = !DILocation(line: 2306, column: 33, scope: !442)
!448 = !DILocation(line: 2306, column: 36, scope: !442)
!449 = !DILocation(line: 2306, column: 11, scope: !442)
!450 = !DILocation(line: 2307, column: 1, scope: !442)
!451 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !319, file: !319, line: 2379, type: !452, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!452 = !DISubroutineType(types: !453)
!453 = !{!6, !322, !6}
!454 = !DILocalVariable(name: "a", arg: 1, scope: !451, file: !319, line: 2379, type: !322)
!455 = !DILocation(line: 2379, column: 36, scope: !451)
!456 = !DILocalVariable(name: "v", arg: 2, scope: !451, file: !319, line: 2379, type: !6)
!457 = !DILocation(line: 2379, column: 49, scope: !451)
!458 = !DILocation(line: 2381, column: 5, scope: !451)
!459 = !{i64 2147957577}
!460 = !DILocalVariable(name: "tmp", scope: !451, file: !319, line: 2382, type: !6)
!461 = !DILocation(line: 2382, column: 15, scope: !451)
!462 = !DILocation(line: 2382, column: 52, scope: !451)
!463 = !DILocation(line: 2382, column: 55, scope: !451)
!464 = !DILocation(line: 2382, column: 59, scope: !451)
!465 = !DILocation(line: 2382, column: 32, scope: !451)
!466 = !DILocation(line: 2383, column: 5, scope: !451)
!467 = !{i64 2147957617}
!468 = !DILocation(line: 2384, column: 12, scope: !451)
!469 = !DILocation(line: 2384, column: 5, scope: !451)
