; ModuleID = '/opt/libvsync/test/spinlock/semaphore.c'
source_filename = "/opt/libvsync/test/spinlock/semaphore.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.semaphore_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !66
@.str = private unnamed_addr constant [25 x i8] c"g_cs_x and g_cs_y differ\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [32 x i8] c"a && \22g_cs_x and g_cs_y differ\22\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [60 x i8] c"/opt/libvsync/test/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !29
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !34
@.str.3 = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.4 = private unnamed_addr constant [12 x i8] c"g_cs_x == 2\00", align 1, !dbg !48
@g_semaphore = dso_local global %struct.semaphore_s zeroinitializer, align 4, !dbg !53

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !76 {
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !80 {
  ret void, !dbg !81
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !82 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !86, !DIExpression(), !87)
  br label %3, !dbg !88

3:                                                ; preds = %1
  br label %4, !dbg !89

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !91
  br label %6, !dbg !91

6:                                                ; preds = %4
  br label %7, !dbg !93

7:                                                ; preds = %6
  br label %8, !dbg !91

8:                                                ; preds = %7
  br label %9, !dbg !89

9:                                                ; preds = %8
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !95
  %11 = add i32 %10, 1, !dbg !95
  store i32 %11, ptr @g_cs_x, align 4, !dbg !95
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !96
  %13 = add i32 %12, 1, !dbg !96
  store i32 %13, ptr @g_cs_y, align 4, !dbg !96
  ret void, !dbg !97
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !98 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !99, !DIExpression(), !100)
  br label %4, !dbg !101

4:                                                ; preds = %1
  br label %5, !dbg !102

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !104
  br label %7, !dbg !104

7:                                                ; preds = %5
  br label %8, !dbg !106

8:                                                ; preds = %7
  br label %9, !dbg !104

9:                                                ; preds = %8
  br label %10, !dbg !102

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !108, !DIExpression(), !109)
  %11 = load i32, ptr @g_cs_x, align 4, !dbg !110
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !111
  %13 = icmp eq i32 %11, %12, !dbg !112
  %14 = zext i1 %13 to i32, !dbg !112
  store i32 %14, ptr %3, align 4, !dbg !109
  %15 = load i32, ptr %3, align 4, !dbg !113
  %16 = icmp ne i32 %15, 0, !dbg !113
  br i1 %16, label %17, label %19, !dbg !113

17:                                               ; preds = %10
  br i1 true, label %18, label %19, !dbg !116

18:                                               ; preds = %17
  br label %20, !dbg !116

19:                                               ; preds = %17, %10
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !113
  unreachable, !dbg !113

20:                                               ; preds = %18
  ret void, !dbg !117
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !118 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !119
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !119
  %3 = icmp eq i32 %1, %2, !dbg !119
  br i1 %3, label %4, label %5, !dbg !122

4:                                                ; preds = %0
  br label %6, !dbg !122

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 135, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !119
  unreachable, !dbg !119

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !123
  %8 = icmp eq i32 %7, 2, !dbg !123
  br i1 %8, label %9, label %10, !dbg !126

9:                                                ; preds = %6
  br label %11, !dbg !126

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 136, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !123
  unreachable, !dbg !123

11:                                               ; preds = %9
  ret void, !dbg !127
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !128 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !132, !DIExpression(), !139)
  call void @init(), !dbg !140
    #dbg_declare(ptr %3, !141, !DIExpression(), !143)
  store i32 0, ptr %3, align 4, !dbg !143
  br label %6, !dbg !144

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !145
  %8 = icmp ult i32 %7, 2, !dbg !147
  br i1 %8, label %9, label %18, !dbg !148

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !149
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !151
  %12 = load i32, ptr %3, align 4, !dbg !152
  %13 = inttoptr i32 %12 to ptr, !dbg !153
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !154
  br label %15, !dbg !155

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !156
  %17 = add i32 %16, 1, !dbg !156
  store i32 %17, ptr %3, align 4, !dbg !156
  br label %6, !dbg !157, !llvm.loop !158

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !161, !DIExpression(), !163)
  store i32 2, ptr %4, align 4, !dbg !163
  br label %19, !dbg !164

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !165
  %21 = icmp ult i32 %20, 3, !dbg !167
  br i1 %21, label %22, label %31, !dbg !168

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !169
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !171
  %25 = load i32, ptr %4, align 4, !dbg !172
  %26 = inttoptr i32 %25 to ptr, !dbg !173
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !174
  br label %28, !dbg !175

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !176
  %30 = add i32 %29, 1, !dbg !176
  store i32 %30, ptr %4, align 4, !dbg !176
  br label %19, !dbg !177, !llvm.loop !178

31:                                               ; preds = %19
  call void @post(), !dbg !180
    #dbg_declare(ptr %5, !181, !DIExpression(), !183)
  store i32 0, ptr %5, align 4, !dbg !183
  br label %32, !dbg !184

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !185
  %34 = icmp ult i32 %33, 3, !dbg !187
  br i1 %34, label %35, label %43, !dbg !188

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !189
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !191
  %38 = load i32, ptr %37, align 4, !dbg !191
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !192
  br label %40, !dbg !193

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !194
  %42 = add i32 %41, 1, !dbg !194
  store i32 %42, ptr %5, align 4, !dbg !194
  br label %32, !dbg !195, !llvm.loop !196

43:                                               ; preds = %32
  call void @check(), !dbg !198
  call void @fini(), !dbg !199
  ret i32 0, !dbg !200
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !201 {
  call void @semaphore_init(ptr noundef @g_semaphore, i32 noundef 3), !dbg !202
  ret void, !dbg !203
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !204 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
    #dbg_declare(ptr %3, !209, !DIExpression(), !210)
  %4 = load ptr, ptr %2, align 4, !dbg !211
  %5 = ptrtoint ptr %4 to i32, !dbg !212
  store i32 %5, ptr %3, align 4, !dbg !210
  %6 = load i32, ptr %3, align 4, !dbg !213
  call void @writer_acquire(i32 noundef %6), !dbg !214
  %7 = load i32, ptr %3, align 4, !dbg !215
  call void @writer_cs(i32 noundef %7), !dbg !216
  %8 = load i32, ptr %3, align 4, !dbg !217
  call void @writer_release(i32 noundef %8), !dbg !218
  ret ptr null, !dbg !219
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !220 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !221, !DIExpression(), !222)
    #dbg_declare(ptr %3, !223, !DIExpression(), !224)
  %4 = load ptr, ptr %2, align 4, !dbg !225
  %5 = ptrtoint ptr %4 to i32, !dbg !226
  store i32 %5, ptr %3, align 4, !dbg !224
  %6 = load i32, ptr %3, align 4, !dbg !227
  call void @reader_acquire(i32 noundef %6), !dbg !228
  %7 = load i32, ptr %3, align 4, !dbg !229
  call void @reader_cs(i32 noundef %7), !dbg !230
  %8 = load i32, ptr %3, align 4, !dbg !231
  call void @reader_release(i32 noundef %8), !dbg !232
  ret ptr null, !dbg !233
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_init(ptr noundef %0, i32 noundef %1) #0 !dbg !234 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !238, !DIExpression(), !239)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !240, !DIExpression(), !241)
  %5 = load ptr, ptr %3, align 4, !dbg !242
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !243
  %7 = load i32, ptr %4, align 4, !dbg !244
  call void @vatomic32_write(ptr noundef %6, i32 noundef %7), !dbg !245
  ret void, !dbg !246
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !247 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
  br label %3, !dbg !250

3:                                                ; preds = %1
  br label %4, !dbg !251

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !253
  br label %6, !dbg !253

6:                                                ; preds = %4
  br label %7, !dbg !255

7:                                                ; preds = %6
  br label %8, !dbg !253

8:                                                ; preds = %7
  br label %9, !dbg !251

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 3), !dbg !257
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !259 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !260, !DIExpression(), !261)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !262, !DIExpression(), !263)
  %5 = load ptr, ptr %3, align 4, !dbg !264
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !265
  %7 = load i32, ptr %4, align 4, !dbg !266
  %8 = load i32, ptr %4, align 4, !dbg !267
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !268
  ret void, !dbg !269
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !270 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !271, !DIExpression(), !272)
  br label %3, !dbg !273

3:                                                ; preds = %1
  br label %4, !dbg !274

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !276
  br label %6, !dbg !276

6:                                                ; preds = %4
  br label %7, !dbg !278

7:                                                ; preds = %6
  br label %8, !dbg !276

8:                                                ; preds = %7
  br label %9, !dbg !274

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 3), !dbg !280
  ret void, !dbg !281
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !282 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !283, !DIExpression(), !284)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !285, !DIExpression(), !286)
  %5 = load ptr, ptr %3, align 4, !dbg !287
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !288
  %7 = load i32, ptr %4, align 4, !dbg !289
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !290
  ret void, !dbg !291
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !292 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !293, !DIExpression(), !294)
  br label %3, !dbg !295

3:                                                ; preds = %1
  br label %4, !dbg !296

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !298
  br label %6, !dbg !298

6:                                                ; preds = %4
  br label %7, !dbg !300

7:                                                ; preds = %6
  br label %8, !dbg !298

8:                                                ; preds = %7
  br label %9, !dbg !296

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 1), !dbg !302
  ret void, !dbg !303
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !304 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !305, !DIExpression(), !306)
  br label %3, !dbg !307

3:                                                ; preds = %1
  br label %4, !dbg !308

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !310
  br label %6, !dbg !310

6:                                                ; preds = %4
  br label %7, !dbg !312

7:                                                ; preds = %6
  br label %8, !dbg !310

8:                                                ; preds = %7
  br label %9, !dbg !308

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 1), !dbg !314
  ret void, !dbg !315
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !316 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !321, !DIExpression(), !322)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !323, !DIExpression(), !324)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !325, !srcloc !326
  %6 = load ptr, ptr %3, align 4, !dbg !327
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !328
  %8 = load i32, ptr %4, align 4, !dbg !329
  store i32 %8, ptr %5, align 4, !dbg !330
  %9 = load i32, ptr %5, align 4, !dbg !330
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !330
  call void asm sideeffect "", "~{memory}"() #5, !dbg !331, !srcloc !332
  ret void, !dbg !333
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !334 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !338, !DIExpression(), !339)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !340, !DIExpression(), !341)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !342, !DIExpression(), !343)
    #dbg_declare(ptr %7, !344, !DIExpression(), !345)
  store i32 0, ptr %7, align 4, !dbg !345
    #dbg_declare(ptr %8, !346, !DIExpression(), !347)
  %9 = load ptr, ptr %4, align 4, !dbg !348
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !349
  store i32 %10, ptr %8, align 4, !dbg !347
  br label %11, !dbg !350

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !351
  store i32 %12, ptr %7, align 4, !dbg !353
  br label %13, !dbg !354

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !355
  %15 = load i32, ptr %5, align 4, !dbg !356
  %16 = icmp uge i32 %14, %15, !dbg !357
  %17 = xor i1 %16, true, !dbg !358
  br i1 %17, label %18, label %22, !dbg !354

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 4, !dbg !359
  %20 = load i32, ptr %7, align 4, !dbg !361
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !362
  store i32 %21, ptr %7, align 4, !dbg !363
  br label %13, !dbg !354, !llvm.loop !364

22:                                               ; preds = %13
  br label %23, !dbg !366

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 4, !dbg !367
  %25 = load i32, ptr %7, align 4, !dbg !368
  %26 = load i32, ptr %7, align 4, !dbg !369
  %27 = load i32, ptr %6, align 4, !dbg !370
  %28 = sub i32 %26, %27, !dbg !371
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !372
  store i32 %29, ptr %8, align 4, !dbg !373
  %30 = load i32, ptr %7, align 4, !dbg !374
  %31 = icmp ne i32 %29, %30, !dbg !375
  br i1 %31, label %11, label %32, !dbg !366, !llvm.loop !376

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !378
  ret i32 %33, !dbg !379
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !380 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !385, !DIExpression(), !386)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !387, !srcloc !388
    #dbg_declare(ptr %3, !389, !DIExpression(), !390)
  %5 = load ptr, ptr %2, align 4, !dbg !391
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !392
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !393
  store i32 %7, ptr %4, align 4, !dbg !393
  %8 = load i32, ptr %4, align 4, !dbg !393
  store i32 %8, ptr %3, align 4, !dbg !390
  call void asm sideeffect "", "~{memory}"() #5, !dbg !394, !srcloc !395
  %9 = load i32, ptr %3, align 4, !dbg !396
  ret i32 %9, !dbg !397
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !398 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !401, !DIExpression(), !402)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !403, !DIExpression(), !404)
    #dbg_declare(ptr %5, !405, !DIExpression(), !406)
  store i32 0, ptr %5, align 4, !dbg !406
    #dbg_declare(ptr %6, !407, !DIExpression(), !409)
  store i32 0, ptr %6, align 4, !dbg !409
  br label %7, !dbg !409

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !410
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !410
  store i32 %9, ptr %5, align 4, !dbg !410
  %10 = load i32, ptr %5, align 4, !dbg !410
  %11 = load i32, ptr %4, align 4, !dbg !410
  %12 = icmp eq i32 %10, %11, !dbg !410
  %13 = zext i1 %12 to i32, !dbg !410
  store i32 %13, ptr %6, align 4, !dbg !410
  %14 = load i32, ptr %6, align 4, !dbg !410
  %15 = icmp ne i32 %14, 0, !dbg !409
  br i1 %15, label %16, label %19, !dbg !409

16:                                               ; preds = %7
  br label %17, !dbg !412

17:                                               ; preds = %16
  br label %18, !dbg !414

18:                                               ; preds = %17
  br label %7, !dbg !410, !llvm.loop !416

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !418
  ret i32 %20, !dbg !419
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !420 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !421, !DIExpression(), !422)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !423, !DIExpression(), !424)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !425, !DIExpression(), !426)
    #dbg_declare(ptr %7, !427, !DIExpression(), !428)
  %10 = load i32, ptr %5, align 4, !dbg !429
  store i32 %10, ptr %7, align 4, !dbg !428
  call void asm sideeffect "", "~{memory}"() #5, !dbg !430, !srcloc !431
  %11 = load ptr, ptr %4, align 4, !dbg !432
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !433
  %13 = load i32, ptr %6, align 4, !dbg !434
  store i32 %13, ptr %8, align 4, !dbg !435
  %14 = load i32, ptr %7, align 4, !dbg !435
  %15 = load i32, ptr %8, align 4, !dbg !435
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !435
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !435
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !435
  br i1 %18, label %20, label %19, !dbg !435

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !435
  br label %20, !dbg !435

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !435
  store i8 %21, ptr %9, align 1, !dbg !435
  %22 = load i8, ptr %9, align 1, !dbg !435
  %23 = trunc i8 %22 to i1, !dbg !435
  call void asm sideeffect "", "~{memory}"() #5, !dbg !436, !srcloc !437
  %24 = load i32, ptr %7, align 4, !dbg !438
  ret i32 %24, !dbg !439
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !440 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !441, !DIExpression(), !442)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !443, !DIExpression(), !444)
  %5 = load ptr, ptr %3, align 4, !dbg !445
  %6 = load i32, ptr %4, align 4, !dbg !446
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !447
  ret void, !dbg !448
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !449 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !452, !DIExpression(), !453)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !454, !DIExpression(), !455)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !456, !srcloc !457
    #dbg_declare(ptr %5, !458, !DIExpression(), !459)
  %8 = load ptr, ptr %3, align 4, !dbg !460
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !461
  %10 = load i32, ptr %4, align 4, !dbg !462
  store i32 %10, ptr %6, align 4, !dbg !463
  %11 = load i32, ptr %6, align 4, !dbg !463
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !463
  store i32 %12, ptr %7, align 4, !dbg !463
  %13 = load i32, ptr %7, align 4, !dbg !463
  store i32 %13, ptr %5, align 4, !dbg !459
  call void asm sideeffect "", "~{memory}"() #5, !dbg !464, !srcloc !465
  %14 = load i32, ptr %5, align 4, !dbg !466
  ret i32 %14, !dbg !467
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!68, !69, !70, !71, !72, !73, !74}
!llvm.ident = !{!75}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 115, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/semaphore.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!17, !24, !29, !34, !40, !45, !48, !53, !0, !66}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 130, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 200, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 25)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 130, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 32)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 130, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 480, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 60)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !19, line: 130, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 208, elements: !38)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!38 = !{!39}
!39 = !DISubrange(count: 26)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 135, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 17)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !19, line: 135, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 136, elements: !43)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !19, line: 136, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 12)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "g_semaphore", scope: !2, file: !55, line: 20, type: !56, isLocal: false, isDefinition: true)
!55 = !DIFile(filename: "libvsync/test/spinlock/semaphore.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "semaphore_t", file: !57, line: 23, baseType: !58)
!57 = !DIFile(filename: "libvsync/include/vsync/spinlock/semaphore.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bacec207ec49ce6e19e7aeaabf30f612")
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "semaphore_s", file: !57, line: 21, size: 32, elements: !59)
!59 = !{!60}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !58, file: !57, line: 22, baseType: !61, size: 32, align: 32)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !62, line: 35, baseType: !63)
!62 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !62, line: 33, size: 32, align: 32, elements: !64)
!64 = !{!65}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !63, file: !62, line: 34, baseType: !6, size: 32)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 116, type: !6, isLocal: true, isDefinition: true)
!68 = !{i32 7, !"Dwarf Version", i32 5}
!69 = !{i32 2, !"Debug Info Version", i32 3}
!70 = !{i32 1, !"wchar_size", i32 4}
!71 = !{i32 1, !"min_enum_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"frame-pointer", i32 2}
!75 = !{!"Debian clang version 19.1.7 (3+b1)"}
!76 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 68, type: !77, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!77 = !DISubroutineType(types: !78)
!78 = !{null}
!79 = !DILocation(line: 70, column: 1, scope: !76)
!80 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 77, type: !77, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!81 = !DILocation(line: 79, column: 1, scope: !80)
!82 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 119, type: !83, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!83 = !DISubroutineType(types: !84)
!84 = !{null, !6}
!85 = !{}
!86 = !DILocalVariable(name: "tid", arg: 1, scope: !82, file: !19, line: 119, type: !6)
!87 = !DILocation(line: 119, column: 21, scope: !82)
!88 = !DILocation(line: 121, column: 5, scope: !82)
!89 = !DILocation(line: 121, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !82, file: !19, line: 121, column: 5)
!91 = !DILocation(line: 121, column: 5, scope: !92)
!92 = distinct !DILexicalBlock(scope: !90, file: !19, line: 121, column: 5)
!93 = !DILocation(line: 121, column: 5, scope: !94)
!94 = distinct !DILexicalBlock(scope: !92, file: !19, line: 121, column: 5)
!95 = !DILocation(line: 122, column: 11, scope: !82)
!96 = !DILocation(line: 123, column: 11, scope: !82)
!97 = !DILocation(line: 124, column: 1, scope: !82)
!98 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 126, type: !83, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!99 = !DILocalVariable(name: "tid", arg: 1, scope: !98, file: !19, line: 126, type: !6)
!100 = !DILocation(line: 126, column: 21, scope: !98)
!101 = !DILocation(line: 128, column: 5, scope: !98)
!102 = !DILocation(line: 128, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !98, file: !19, line: 128, column: 5)
!104 = !DILocation(line: 128, column: 5, scope: !105)
!105 = distinct !DILexicalBlock(scope: !103, file: !19, line: 128, column: 5)
!106 = !DILocation(line: 128, column: 5, scope: !107)
!107 = distinct !DILexicalBlock(scope: !105, file: !19, line: 128, column: 5)
!108 = !DILocalVariable(name: "a", scope: !98, file: !19, line: 129, type: !12)
!109 = !DILocation(line: 129, column: 14, scope: !98)
!110 = !DILocation(line: 129, column: 19, scope: !98)
!111 = !DILocation(line: 129, column: 29, scope: !98)
!112 = !DILocation(line: 129, column: 26, scope: !98)
!113 = !DILocation(line: 130, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !115, file: !19, line: 130, column: 5)
!115 = distinct !DILexicalBlock(scope: !98, file: !19, line: 130, column: 5)
!116 = !DILocation(line: 130, column: 5, scope: !115)
!117 = !DILocation(line: 131, column: 1, scope: !98)
!118 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 133, type: !77, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!119 = !DILocation(line: 135, column: 5, scope: !120)
!120 = distinct !DILexicalBlock(scope: !121, file: !19, line: 135, column: 5)
!121 = distinct !DILexicalBlock(scope: !118, file: !19, line: 135, column: 5)
!122 = !DILocation(line: 135, column: 5, scope: !121)
!123 = !DILocation(line: 136, column: 5, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !19, line: 136, column: 5)
!125 = distinct !DILexicalBlock(scope: !118, file: !19, line: 136, column: 5)
!126 = !DILocation(line: 136, column: 5, scope: !125)
!127 = !DILocation(line: 137, column: 1, scope: !118)
!128 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 162, type: !129, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!129 = !DISubroutineType(types: !130)
!130 = !{!131}
!131 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!132 = !DILocalVariable(name: "t", scope: !128, file: !19, line: 164, type: !133)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !134, size: 96, elements: !137)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !135, line: 27, baseType: !136)
!135 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!136 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!137 = !{!138}
!138 = !DISubrange(count: 3)
!139 = !DILocation(line: 164, column: 15, scope: !128)
!140 = !DILocation(line: 171, column: 5, scope: !128)
!141 = !DILocalVariable(name: "i", scope: !142, file: !19, line: 173, type: !13)
!142 = distinct !DILexicalBlock(scope: !128, file: !19, line: 173, column: 5)
!143 = !DILocation(line: 173, column: 21, scope: !142)
!144 = !DILocation(line: 173, column: 10, scope: !142)
!145 = !DILocation(line: 173, column: 28, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !19, line: 173, column: 5)
!147 = !DILocation(line: 173, column: 30, scope: !146)
!148 = !DILocation(line: 173, column: 5, scope: !142)
!149 = !DILocation(line: 174, column: 33, scope: !150)
!150 = distinct !DILexicalBlock(scope: !146, file: !19, line: 173, column: 47)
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
!161 = !DILocalVariable(name: "i", scope: !162, file: !19, line: 177, type: !13)
!162 = distinct !DILexicalBlock(scope: !128, file: !19, line: 177, column: 5)
!163 = !DILocation(line: 177, column: 21, scope: !162)
!164 = !DILocation(line: 177, column: 10, scope: !162)
!165 = !DILocation(line: 177, column: 35, scope: !166)
!166 = distinct !DILexicalBlock(scope: !162, file: !19, line: 177, column: 5)
!167 = !DILocation(line: 177, column: 37, scope: !166)
!168 = !DILocation(line: 177, column: 5, scope: !162)
!169 = !DILocation(line: 178, column: 33, scope: !170)
!170 = distinct !DILexicalBlock(scope: !166, file: !19, line: 177, column: 54)
!171 = !DILocation(line: 178, column: 31, scope: !170)
!172 = !DILocation(line: 178, column: 56, scope: !170)
!173 = !DILocation(line: 178, column: 48, scope: !170)
!174 = !DILocation(line: 178, column: 15, scope: !170)
!175 = !DILocation(line: 179, column: 5, scope: !170)
!176 = !DILocation(line: 177, column: 50, scope: !166)
!177 = !DILocation(line: 177, column: 5, scope: !166)
!178 = distinct !{!178, !168, !179, !160}
!179 = !DILocation(line: 179, column: 5, scope: !162)
!180 = !DILocation(line: 181, column: 5, scope: !128)
!181 = !DILocalVariable(name: "i", scope: !182, file: !19, line: 183, type: !13)
!182 = distinct !DILexicalBlock(scope: !128, file: !19, line: 183, column: 5)
!183 = !DILocation(line: 183, column: 21, scope: !182)
!184 = !DILocation(line: 183, column: 10, scope: !182)
!185 = !DILocation(line: 183, column: 28, scope: !186)
!186 = distinct !DILexicalBlock(scope: !182, file: !19, line: 183, column: 5)
!187 = !DILocation(line: 183, column: 30, scope: !186)
!188 = !DILocation(line: 183, column: 5, scope: !182)
!189 = !DILocation(line: 184, column: 30, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !19, line: 183, column: 47)
!191 = !DILocation(line: 184, column: 28, scope: !190)
!192 = !DILocation(line: 184, column: 15, scope: !190)
!193 = !DILocation(line: 185, column: 5, scope: !190)
!194 = !DILocation(line: 183, column: 43, scope: !186)
!195 = !DILocation(line: 183, column: 5, scope: !186)
!196 = distinct !{!196, !188, !197, !160}
!197 = !DILocation(line: 185, column: 5, scope: !182)
!198 = !DILocation(line: 192, column: 5, scope: !128)
!199 = !DILocation(line: 193, column: 5, scope: !128)
!200 = !DILocation(line: 195, column: 5, scope: !128)
!201 = distinct !DISubprogram(name: "init", scope: !55, file: !55, line: 24, type: !77, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!202 = !DILocation(line: 26, column: 5, scope: !201)
!203 = !DILocation(line: 27, column: 1, scope: !201)
!204 = distinct !DISubprogram(name: "writer", scope: !19, file: !19, line: 141, type: !205, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!205 = !DISubroutineType(types: !206)
!206 = !{!5, !5}
!207 = !DILocalVariable(name: "arg", arg: 1, scope: !204, file: !19, line: 141, type: !5)
!208 = !DILocation(line: 141, column: 14, scope: !204)
!209 = !DILocalVariable(name: "tid", scope: !204, file: !19, line: 143, type: !6)
!210 = !DILocation(line: 143, column: 15, scope: !204)
!211 = !DILocation(line: 143, column: 44, scope: !204)
!212 = !DILocation(line: 143, column: 32, scope: !204)
!213 = !DILocation(line: 144, column: 20, scope: !204)
!214 = !DILocation(line: 144, column: 5, scope: !204)
!215 = !DILocation(line: 145, column: 15, scope: !204)
!216 = !DILocation(line: 145, column: 5, scope: !204)
!217 = !DILocation(line: 146, column: 20, scope: !204)
!218 = !DILocation(line: 146, column: 5, scope: !204)
!219 = !DILocation(line: 147, column: 5, scope: !204)
!220 = distinct !DISubprogram(name: "reader", scope: !19, file: !19, line: 151, type: !205, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!221 = !DILocalVariable(name: "arg", arg: 1, scope: !220, file: !19, line: 151, type: !5)
!222 = !DILocation(line: 151, column: 14, scope: !220)
!223 = !DILocalVariable(name: "tid", scope: !220, file: !19, line: 153, type: !6)
!224 = !DILocation(line: 153, column: 15, scope: !220)
!225 = !DILocation(line: 153, column: 44, scope: !220)
!226 = !DILocation(line: 153, column: 32, scope: !220)
!227 = !DILocation(line: 154, column: 20, scope: !220)
!228 = !DILocation(line: 154, column: 5, scope: !220)
!229 = !DILocation(line: 155, column: 15, scope: !220)
!230 = !DILocation(line: 155, column: 5, scope: !220)
!231 = !DILocation(line: 156, column: 20, scope: !220)
!232 = !DILocation(line: 156, column: 5, scope: !220)
!233 = !DILocation(line: 158, column: 5, scope: !220)
!234 = distinct !DISubprogram(name: "semaphore_init", scope: !57, file: !57, line: 40, type: !235, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!235 = !DISubroutineType(types: !236)
!236 = !{null, !237, !6}
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!238 = !DILocalVariable(name: "s", arg: 1, scope: !234, file: !57, line: 40, type: !237)
!239 = !DILocation(line: 40, column: 29, scope: !234)
!240 = !DILocalVariable(name: "n", arg: 2, scope: !234, file: !57, line: 40, type: !6)
!241 = !DILocation(line: 40, column: 42, scope: !234)
!242 = !DILocation(line: 42, column: 22, scope: !234)
!243 = !DILocation(line: 42, column: 25, scope: !234)
!244 = !DILocation(line: 42, column: 28, scope: !234)
!245 = !DILocation(line: 42, column: 5, scope: !234)
!246 = !DILocation(line: 43, column: 1, scope: !234)
!247 = distinct !DISubprogram(name: "writer_acquire", scope: !55, file: !55, line: 30, type: !83, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!248 = !DILocalVariable(name: "tid", arg: 1, scope: !247, file: !55, line: 30, type: !6)
!249 = !DILocation(line: 30, column: 26, scope: !247)
!250 = !DILocation(line: 32, column: 5, scope: !247)
!251 = !DILocation(line: 32, column: 5, scope: !252)
!252 = distinct !DILexicalBlock(scope: !247, file: !55, line: 32, column: 5)
!253 = !DILocation(line: 32, column: 5, scope: !254)
!254 = distinct !DILexicalBlock(scope: !252, file: !55, line: 32, column: 5)
!255 = !DILocation(line: 32, column: 5, scope: !256)
!256 = distinct !DILexicalBlock(scope: !254, file: !55, line: 32, column: 5)
!257 = !DILocation(line: 33, column: 5, scope: !247)
!258 = !DILocation(line: 34, column: 1, scope: !247)
!259 = distinct !DISubprogram(name: "semaphore_acquire", scope: !57, file: !57, line: 55, type: !235, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!260 = !DILocalVariable(name: "s", arg: 1, scope: !259, file: !57, line: 55, type: !237)
!261 = !DILocation(line: 55, column: 32, scope: !259)
!262 = !DILocalVariable(name: "i", arg: 2, scope: !259, file: !57, line: 55, type: !6)
!263 = !DILocation(line: 55, column: 45, scope: !259)
!264 = !DILocation(line: 60, column: 33, scope: !259)
!265 = !DILocation(line: 60, column: 36, scope: !259)
!266 = !DILocation(line: 60, column: 39, scope: !259)
!267 = !DILocation(line: 60, column: 42, scope: !259)
!268 = !DILocation(line: 60, column: 5, scope: !259)
!269 = !DILocation(line: 61, column: 1, scope: !259)
!270 = distinct !DISubprogram(name: "writer_release", scope: !55, file: !55, line: 37, type: !83, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!271 = !DILocalVariable(name: "tid", arg: 1, scope: !270, file: !55, line: 37, type: !6)
!272 = !DILocation(line: 37, column: 26, scope: !270)
!273 = !DILocation(line: 39, column: 5, scope: !270)
!274 = !DILocation(line: 39, column: 5, scope: !275)
!275 = distinct !DILexicalBlock(scope: !270, file: !55, line: 39, column: 5)
!276 = !DILocation(line: 39, column: 5, scope: !277)
!277 = distinct !DILexicalBlock(scope: !275, file: !55, line: 39, column: 5)
!278 = !DILocation(line: 39, column: 5, scope: !279)
!279 = distinct !DILexicalBlock(scope: !277, file: !55, line: 39, column: 5)
!280 = !DILocation(line: 40, column: 5, scope: !270)
!281 = !DILocation(line: 41, column: 1, scope: !270)
!282 = distinct !DISubprogram(name: "semaphore_release", scope: !57, file: !57, line: 88, type: !235, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!283 = !DILocalVariable(name: "s", arg: 1, scope: !282, file: !57, line: 88, type: !237)
!284 = !DILocation(line: 88, column: 32, scope: !282)
!285 = !DILocalVariable(name: "i", arg: 2, scope: !282, file: !57, line: 88, type: !6)
!286 = !DILocation(line: 88, column: 45, scope: !282)
!287 = !DILocation(line: 90, column: 24, scope: !282)
!288 = !DILocation(line: 90, column: 27, scope: !282)
!289 = !DILocation(line: 90, column: 30, scope: !282)
!290 = !DILocation(line: 90, column: 5, scope: !282)
!291 = !DILocation(line: 91, column: 1, scope: !282)
!292 = distinct !DISubprogram(name: "reader_acquire", scope: !55, file: !55, line: 43, type: !83, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!293 = !DILocalVariable(name: "tid", arg: 1, scope: !292, file: !55, line: 43, type: !6)
!294 = !DILocation(line: 43, column: 26, scope: !292)
!295 = !DILocation(line: 45, column: 5, scope: !292)
!296 = !DILocation(line: 45, column: 5, scope: !297)
!297 = distinct !DILexicalBlock(scope: !292, file: !55, line: 45, column: 5)
!298 = !DILocation(line: 45, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !297, file: !55, line: 45, column: 5)
!300 = !DILocation(line: 45, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !299, file: !55, line: 45, column: 5)
!302 = !DILocation(line: 46, column: 5, scope: !292)
!303 = !DILocation(line: 47, column: 1, scope: !292)
!304 = distinct !DISubprogram(name: "reader_release", scope: !55, file: !55, line: 50, type: !83, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!305 = !DILocalVariable(name: "tid", arg: 1, scope: !304, file: !55, line: 50, type: !6)
!306 = !DILocation(line: 50, column: 26, scope: !304)
!307 = !DILocation(line: 52, column: 5, scope: !304)
!308 = !DILocation(line: 52, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !304, file: !55, line: 52, column: 5)
!310 = !DILocation(line: 52, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !309, file: !55, line: 52, column: 5)
!312 = !DILocation(line: 52, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !311, file: !55, line: 52, column: 5)
!314 = !DILocation(line: 53, column: 5, scope: !304)
!315 = !DILocation(line: 54, column: 1, scope: !304)
!316 = distinct !DISubprogram(name: "vatomic32_write", scope: !317, file: !317, line: 415, type: !318, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!317 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!318 = !DISubroutineType(types: !319)
!319 = !{null, !320, !6}
!320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!321 = !DILocalVariable(name: "a", arg: 1, scope: !316, file: !317, line: 415, type: !320)
!322 = !DILocation(line: 415, column: 30, scope: !316)
!323 = !DILocalVariable(name: "v", arg: 2, scope: !316, file: !317, line: 415, type: !6)
!324 = !DILocation(line: 415, column: 43, scope: !316)
!325 = !DILocation(line: 417, column: 5, scope: !316)
!326 = !{i64 2147946357}
!327 = !DILocation(line: 418, column: 23, scope: !316)
!328 = !DILocation(line: 418, column: 26, scope: !316)
!329 = !DILocation(line: 418, column: 30, scope: !316)
!330 = !DILocation(line: 418, column: 5, scope: !316)
!331 = !DILocation(line: 419, column: 5, scope: !316)
!332 = !{i64 2147946397}
!333 = !DILocation(line: 420, column: 1, scope: !316)
!334 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !335, file: !335, line: 5445, type: !336, scopeLine: 5446, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!335 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!336 = !DISubroutineType(types: !337)
!337 = !{!6, !320, !6, !6}
!338 = !DILocalVariable(name: "a", arg: 1, scope: !334, file: !335, line: 5445, type: !320)
!339 = !DILocation(line: 5445, column: 41, scope: !334)
!340 = !DILocalVariable(name: "c", arg: 2, scope: !334, file: !335, line: 5445, type: !6)
!341 = !DILocation(line: 5445, column: 54, scope: !334)
!342 = !DILocalVariable(name: "v", arg: 3, scope: !334, file: !335, line: 5445, type: !6)
!343 = !DILocation(line: 5445, column: 67, scope: !334)
!344 = !DILocalVariable(name: "cur", scope: !334, file: !335, line: 5447, type: !6)
!345 = !DILocation(line: 5447, column: 15, scope: !334)
!346 = !DILocalVariable(name: "old", scope: !334, file: !335, line: 5448, type: !6)
!347 = !DILocation(line: 5448, column: 15, scope: !334)
!348 = !DILocation(line: 5448, column: 40, scope: !334)
!349 = !DILocation(line: 5448, column: 21, scope: !334)
!350 = !DILocation(line: 5449, column: 5, scope: !334)
!351 = !DILocation(line: 5450, column: 15, scope: !352)
!352 = distinct !DILexicalBlock(scope: !334, file: !335, line: 5449, column: 8)
!353 = !DILocation(line: 5450, column: 13, scope: !352)
!354 = !DILocation(line: 5451, column: 9, scope: !352)
!355 = !DILocation(line: 5451, column: 18, scope: !352)
!356 = !DILocation(line: 5451, column: 25, scope: !352)
!357 = !DILocation(line: 5451, column: 22, scope: !352)
!358 = !DILocation(line: 5451, column: 16, scope: !352)
!359 = !DILocation(line: 5452, column: 43, scope: !360)
!360 = distinct !DILexicalBlock(scope: !352, file: !335, line: 5451, column: 29)
!361 = !DILocation(line: 5452, column: 46, scope: !360)
!362 = !DILocation(line: 5452, column: 19, scope: !360)
!363 = !DILocation(line: 5452, column: 17, scope: !360)
!364 = distinct !{!364, !354, !365, !160}
!365 = !DILocation(line: 5453, column: 9, scope: !352)
!366 = !DILocation(line: 5454, column: 5, scope: !352)
!367 = !DILocation(line: 5454, column: 43, scope: !334)
!368 = !DILocation(line: 5454, column: 46, scope: !334)
!369 = !DILocation(line: 5454, column: 51, scope: !334)
!370 = !DILocation(line: 5454, column: 57, scope: !334)
!371 = !DILocation(line: 5454, column: 55, scope: !334)
!372 = !DILocation(line: 5454, column: 21, scope: !334)
!373 = !DILocation(line: 5454, column: 19, scope: !334)
!374 = !DILocation(line: 5454, column: 64, scope: !334)
!375 = !DILocation(line: 5454, column: 61, scope: !334)
!376 = distinct !{!376, !350, !377, !160}
!377 = !DILocation(line: 5454, column: 67, scope: !334)
!378 = !DILocation(line: 5455, column: 12, scope: !334)
!379 = !DILocation(line: 5455, column: 5, scope: !334)
!380 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !317, file: !317, line: 193, type: !381, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!381 = !DISubroutineType(types: !382)
!382 = !{!6, !383}
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !384, size: 32)
!384 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !61)
!385 = !DILocalVariable(name: "a", arg: 1, scope: !380, file: !317, line: 193, type: !383)
!386 = !DILocation(line: 193, column: 39, scope: !380)
!387 = !DILocation(line: 195, column: 5, scope: !380)
!388 = !{i64 2147945109}
!389 = !DILocalVariable(name: "tmp", scope: !380, file: !317, line: 196, type: !6)
!390 = !DILocation(line: 196, column: 15, scope: !380)
!391 = !DILocation(line: 196, column: 49, scope: !380)
!392 = !DILocation(line: 196, column: 52, scope: !380)
!393 = !DILocation(line: 196, column: 32, scope: !380)
!394 = !DILocation(line: 197, column: 5, scope: !380)
!395 = !{i64 2147945149}
!396 = !DILocation(line: 198, column: 12, scope: !380)
!397 = !DILocation(line: 198, column: 5, scope: !380)
!398 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !335, file: !335, line: 4268, type: !399, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!399 = !DISubroutineType(types: !400)
!400 = !{!6, !383, !6}
!401 = !DILocalVariable(name: "a", arg: 1, scope: !398, file: !335, line: 4268, type: !383)
!402 = !DILocation(line: 4268, column: 44, scope: !398)
!403 = !DILocalVariable(name: "c", arg: 2, scope: !398, file: !335, line: 4268, type: !6)
!404 = !DILocation(line: 4268, column: 57, scope: !398)
!405 = !DILocalVariable(name: "cur", scope: !398, file: !335, line: 4270, type: !6)
!406 = !DILocation(line: 4270, column: 15, scope: !398)
!407 = !DILocalVariable(name: "tmp", scope: !408, file: !335, line: 4271, type: !131)
!408 = distinct !DILexicalBlock(scope: !398, file: !335, line: 4271, column: 5)
!409 = !DILocation(line: 4271, column: 5, scope: !408)
!410 = !DILocation(line: 4271, column: 5, scope: !411)
!411 = distinct !DILexicalBlock(scope: !408, file: !335, line: 4271, column: 5)
!412 = !DILocation(line: 4272, column: 9, scope: !413)
!413 = distinct !DILexicalBlock(scope: !411, file: !335, line: 4271, column: 59)
!414 = !DILocation(line: 4272, column: 9, scope: !415)
!415 = distinct !DILexicalBlock(scope: !413, file: !335, line: 4272, column: 9)
!416 = distinct !{!416, !409, !417, !160}
!417 = !DILocation(line: 4273, column: 5, scope: !408)
!418 = !DILocation(line: 4274, column: 12, scope: !398)
!419 = !DILocation(line: 4274, column: 5, scope: !398)
!420 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !317, file: !317, line: 1083, type: !336, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!421 = !DILocalVariable(name: "a", arg: 1, scope: !420, file: !317, line: 1083, type: !320)
!422 = !DILocation(line: 1083, column: 36, scope: !420)
!423 = !DILocalVariable(name: "e", arg: 2, scope: !420, file: !317, line: 1083, type: !6)
!424 = !DILocation(line: 1083, column: 49, scope: !420)
!425 = !DILocalVariable(name: "v", arg: 3, scope: !420, file: !317, line: 1083, type: !6)
!426 = !DILocation(line: 1083, column: 62, scope: !420)
!427 = !DILocalVariable(name: "exp", scope: !420, file: !317, line: 1085, type: !6)
!428 = !DILocation(line: 1085, column: 15, scope: !420)
!429 = !DILocation(line: 1085, column: 32, scope: !420)
!430 = !DILocation(line: 1086, column: 5, scope: !420)
!431 = !{i64 2147949885}
!432 = !DILocation(line: 1087, column: 34, scope: !420)
!433 = !DILocation(line: 1087, column: 37, scope: !420)
!434 = !DILocation(line: 1087, column: 58, scope: !420)
!435 = !DILocation(line: 1087, column: 5, scope: !420)
!436 = !DILocation(line: 1089, column: 5, scope: !420)
!437 = !{i64 2147949927}
!438 = !DILocation(line: 1090, column: 12, scope: !420)
!439 = !DILocation(line: 1090, column: 5, scope: !420)
!440 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !335, file: !335, line: 2304, type: !318, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!441 = !DILocalVariable(name: "a", arg: 1, scope: !440, file: !335, line: 2304, type: !320)
!442 = !DILocation(line: 2304, column: 32, scope: !440)
!443 = !DILocalVariable(name: "v", arg: 2, scope: !440, file: !335, line: 2304, type: !6)
!444 = !DILocation(line: 2304, column: 45, scope: !440)
!445 = !DILocation(line: 2306, column: 33, scope: !440)
!446 = !DILocation(line: 2306, column: 36, scope: !440)
!447 = !DILocation(line: 2306, column: 11, scope: !440)
!448 = !DILocation(line: 2307, column: 1, scope: !440)
!449 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !317, file: !317, line: 2379, type: !450, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!450 = !DISubroutineType(types: !451)
!451 = !{!6, !320, !6}
!452 = !DILocalVariable(name: "a", arg: 1, scope: !449, file: !317, line: 2379, type: !320)
!453 = !DILocation(line: 2379, column: 36, scope: !449)
!454 = !DILocalVariable(name: "v", arg: 2, scope: !449, file: !317, line: 2379, type: !6)
!455 = !DILocation(line: 2379, column: 49, scope: !449)
!456 = !DILocation(line: 2381, column: 5, scope: !449)
!457 = !{i64 2147956545}
!458 = !DILocalVariable(name: "tmp", scope: !449, file: !317, line: 2382, type: !6)
!459 = !DILocation(line: 2382, column: 15, scope: !449)
!460 = !DILocation(line: 2382, column: 52, scope: !449)
!461 = !DILocation(line: 2382, column: 55, scope: !449)
!462 = !DILocation(line: 2382, column: 59, scope: !449)
!463 = !DILocation(line: 2382, column: 32, scope: !449)
!464 = !DILocation(line: 2383, column: 5, scope: !449)
!465 = !{i64 2147956585}
!466 = !DILocation(line: 2384, column: 12, scope: !449)
!467 = !DILocation(line: 2384, column: 5, scope: !449)
