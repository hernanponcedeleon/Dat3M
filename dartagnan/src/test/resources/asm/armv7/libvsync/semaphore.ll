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
@.str.2 = private unnamed_addr constant [55 x i8] c"/opt/libvsync/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !29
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
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 122, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !113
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
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 127, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !119
  unreachable, !dbg !119

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !123
  %8 = icmp eq i32 %7, 2, !dbg !123
  br i1 %8, label %9, label %10, !dbg !126

9:                                                ; preds = %6
  br label %11, !dbg !126

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !123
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
  call void @verification_loop_bound(i32 noundef 3), !dbg !141
    #dbg_declare(ptr %3, !142, !DIExpression(), !144)
  store i32 0, ptr %3, align 4, !dbg !144
  br label %6, !dbg !145

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !146
  %8 = icmp ult i32 %7, 2, !dbg !148
  br i1 %8, label %9, label %18, !dbg !149

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !150
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !152
  %12 = load i32, ptr %3, align 4, !dbg !153
  %13 = inttoptr i32 %12 to ptr, !dbg !154
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !155
  br label %15, !dbg !156

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !157
  %17 = add i32 %16, 1, !dbg !157
  store i32 %17, ptr %3, align 4, !dbg !157
  br label %6, !dbg !158, !llvm.loop !159

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 4), !dbg !162
    #dbg_declare(ptr %4, !163, !DIExpression(), !165)
  store i32 2, ptr %4, align 4, !dbg !165
  br label %19, !dbg !166

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !167
  %21 = icmp ult i32 %20, 3, !dbg !169
  br i1 %21, label %22, label %31, !dbg !170

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !171
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !173
  %25 = load i32, ptr %4, align 4, !dbg !174
  %26 = inttoptr i32 %25 to ptr, !dbg !175
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !176
  br label %28, !dbg !177

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !178
  %30 = add i32 %29, 1, !dbg !178
  store i32 %30, ptr %4, align 4, !dbg !178
  br label %19, !dbg !179, !llvm.loop !180

31:                                               ; preds = %19
  call void @post(), !dbg !182
  call void @verification_loop_bound(i32 noundef 4), !dbg !183
    #dbg_declare(ptr %5, !184, !DIExpression(), !186)
  store i32 0, ptr %5, align 4, !dbg !186
  br label %32, !dbg !187

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !188
  %34 = icmp ult i32 %33, 3, !dbg !190
  br i1 %34, label %35, label %43, !dbg !191

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !192
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !194
  %38 = load i32, ptr %37, align 4, !dbg !194
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !195
  br label %40, !dbg !196

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !197
  %42 = add i32 %41, 1, !dbg !197
  store i32 %42, ptr %5, align 4, !dbg !197
  br label %32, !dbg !198, !llvm.loop !199

43:                                               ; preds = %32
  call void @check(), !dbg !201
  call void @fini(), !dbg !202
  ret i32 0, !dbg !203
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !204 {
  call void @semaphore_init(ptr noundef @g_semaphore, i32 noundef 3), !dbg !205
  ret void, !dbg !206
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !207 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !209, !DIExpression(), !210)
  %3 = load i32, ptr %2, align 4, !dbg !211
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !212
  ret void, !dbg !213
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !214 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
    #dbg_declare(ptr %3, !219, !DIExpression(), !220)
  %4 = load ptr, ptr %2, align 4, !dbg !221
  %5 = ptrtoint ptr %4 to i32, !dbg !222
  store i32 %5, ptr %3, align 4, !dbg !220
  %6 = load i32, ptr %3, align 4, !dbg !223
  call void @writer_acquire(i32 noundef %6), !dbg !224
  %7 = load i32, ptr %3, align 4, !dbg !225
  call void @writer_cs(i32 noundef %7), !dbg !226
  %8 = load i32, ptr %3, align 4, !dbg !227
  call void @writer_release(i32 noundef %8), !dbg !228
  ret ptr null, !dbg !229
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !230 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !231, !DIExpression(), !232)
    #dbg_declare(ptr %3, !233, !DIExpression(), !234)
  %4 = load ptr, ptr %2, align 4, !dbg !235
  %5 = ptrtoint ptr %4 to i32, !dbg !236
  store i32 %5, ptr %3, align 4, !dbg !234
  %6 = load i32, ptr %3, align 4, !dbg !237
  call void @reader_acquire(i32 noundef %6), !dbg !238
  %7 = load i32, ptr %3, align 4, !dbg !239
  call void @reader_cs(i32 noundef %7), !dbg !240
  %8 = load i32, ptr %3, align 4, !dbg !241
  call void @reader_release(i32 noundef %8), !dbg !242
  ret ptr null, !dbg !243
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_init(ptr noundef %0, i32 noundef %1) #0 !dbg !244 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !248, !DIExpression(), !249)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !250, !DIExpression(), !251)
  %5 = load ptr, ptr %3, align 4, !dbg !252
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !253
  %7 = load i32, ptr %4, align 4, !dbg !254
  call void @vatomic32_write(ptr noundef %6, i32 noundef %7), !dbg !255
  ret void, !dbg !256
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !257 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !258, !DIExpression(), !259)
  br label %3, !dbg !260

3:                                                ; preds = %1
  br label %4, !dbg !261

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !263
  br label %6, !dbg !263

6:                                                ; preds = %4
  br label %7, !dbg !265

7:                                                ; preds = %6
  br label %8, !dbg !263

8:                                                ; preds = %7
  br label %9, !dbg !261

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 3), !dbg !267
  ret void, !dbg !268
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !269 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !270, !DIExpression(), !271)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !272, !DIExpression(), !273)
  %5 = load ptr, ptr %3, align 4, !dbg !274
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !275
  %7 = load i32, ptr %4, align 4, !dbg !276
  %8 = load i32, ptr %4, align 4, !dbg !277
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !278
  ret void, !dbg !279
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !280 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
  br label %3, !dbg !283

3:                                                ; preds = %1
  br label %4, !dbg !284

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !286
  br label %6, !dbg !286

6:                                                ; preds = %4
  br label %7, !dbg !288

7:                                                ; preds = %6
  br label %8, !dbg !286

8:                                                ; preds = %7
  br label %9, !dbg !284

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 3), !dbg !290
  ret void, !dbg !291
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !292 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !293, !DIExpression(), !294)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !295, !DIExpression(), !296)
  %5 = load ptr, ptr %3, align 4, !dbg !297
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !298
  %7 = load i32, ptr %4, align 4, !dbg !299
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !300
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !302 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !303, !DIExpression(), !304)
  br label %3, !dbg !305

3:                                                ; preds = %1
  br label %4, !dbg !306

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !308
  br label %6, !dbg !308

6:                                                ; preds = %4
  br label %7, !dbg !310

7:                                                ; preds = %6
  br label %8, !dbg !308

8:                                                ; preds = %7
  br label %9, !dbg !306

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 1), !dbg !312
  ret void, !dbg !313
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !314 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !315, !DIExpression(), !316)
  br label %3, !dbg !317

3:                                                ; preds = %1
  br label %4, !dbg !318

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !320
  br label %6, !dbg !320

6:                                                ; preds = %4
  br label %7, !dbg !322

7:                                                ; preds = %6
  br label %8, !dbg !320

8:                                                ; preds = %7
  br label %9, !dbg !318

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 1), !dbg !324
  ret void, !dbg !325
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !326 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !331, !DIExpression(), !332)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !333, !DIExpression(), !334)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !335, !srcloc !336
  %6 = load ptr, ptr %3, align 4, !dbg !337
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !338
  %8 = load i32, ptr %4, align 4, !dbg !339
  store i32 %8, ptr %5, align 4, !dbg !340
  %9 = load i32, ptr %5, align 4, !dbg !340
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !340
  call void asm sideeffect "", "~{memory}"() #5, !dbg !341, !srcloc !342
  ret void, !dbg !343
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !344 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !348, !DIExpression(), !349)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !350, !DIExpression(), !351)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !352, !DIExpression(), !353)
    #dbg_declare(ptr %7, !354, !DIExpression(), !355)
  store i32 0, ptr %7, align 4, !dbg !355
    #dbg_declare(ptr %8, !356, !DIExpression(), !357)
  %9 = load ptr, ptr %4, align 4, !dbg !358
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !359
  store i32 %10, ptr %8, align 4, !dbg !357
  br label %11, !dbg !360

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !361
  store i32 %12, ptr %7, align 4, !dbg !363
  br label %13, !dbg !364

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !365
  %15 = load i32, ptr %5, align 4, !dbg !366
  %16 = icmp uge i32 %14, %15, !dbg !367
  %17 = xor i1 %16, true, !dbg !368
  br i1 %17, label %18, label %22, !dbg !364

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 4, !dbg !369
  %20 = load i32, ptr %7, align 4, !dbg !371
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !372
  store i32 %21, ptr %7, align 4, !dbg !373
  br label %13, !dbg !364, !llvm.loop !374

22:                                               ; preds = %13
  br label %23, !dbg !376

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 4, !dbg !377
  %25 = load i32, ptr %7, align 4, !dbg !378
  %26 = load i32, ptr %7, align 4, !dbg !379
  %27 = load i32, ptr %6, align 4, !dbg !380
  %28 = sub i32 %26, %27, !dbg !381
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !382
  store i32 %29, ptr %8, align 4, !dbg !383
  %30 = load i32, ptr %7, align 4, !dbg !384
  %31 = icmp ne i32 %29, %30, !dbg !385
  br i1 %31, label %11, label %32, !dbg !376, !llvm.loop !386

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !388
  ret i32 %33, !dbg !389
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !390 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !393, !DIExpression(), !394)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !395, !srcloc !396
    #dbg_declare(ptr %3, !397, !DIExpression(), !398)
  %5 = load ptr, ptr %2, align 4, !dbg !399
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !400
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !401
  store i32 %7, ptr %4, align 4, !dbg !401
  %8 = load i32, ptr %4, align 4, !dbg !401
  store i32 %8, ptr %3, align 4, !dbg !398
  call void asm sideeffect "", "~{memory}"() #5, !dbg !402, !srcloc !403
  %9 = load i32, ptr %3, align 4, !dbg !404
  ret i32 %9, !dbg !405
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !406 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !409, !DIExpression(), !410)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !411, !DIExpression(), !412)
    #dbg_declare(ptr %5, !413, !DIExpression(), !414)
  store i32 0, ptr %5, align 4, !dbg !414
  call void @verification_loop_begin(), !dbg !415
  br label %6, !dbg !415

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !417
  %7 = load ptr, ptr %3, align 4, !dbg !417
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !417
  store i32 %8, ptr %5, align 4, !dbg !417
  %9 = load i32, ptr %5, align 4, !dbg !417
  %10 = load i32, ptr %4, align 4, !dbg !417
  %11 = icmp eq i32 %9, %10, !dbg !417
  br i1 %11, label %12, label %13, !dbg !417

12:                                               ; preds = %6
  br label %14, !dbg !417

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !417
  br label %14, !dbg !417

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !417
  %16 = icmp ne i32 %15, 0, !dbg !415
  br i1 %16, label %17, label %21, !dbg !415

17:                                               ; preds = %14
  br label %18, !dbg !419

18:                                               ; preds = %17
  br label %19, !dbg !421

19:                                               ; preds = %18
  br label %20, !dbg !423

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !417
  br label %6, !dbg !417, !llvm.loop !424

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !426
  ret i32 %22, !dbg !427
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !428 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !429, !DIExpression(), !430)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !431, !DIExpression(), !432)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !433, !DIExpression(), !434)
    #dbg_declare(ptr %7, !435, !DIExpression(), !436)
  %10 = load i32, ptr %5, align 4, !dbg !437
  store i32 %10, ptr %7, align 4, !dbg !436
  call void asm sideeffect "", "~{memory}"() #5, !dbg !438, !srcloc !439
  %11 = load ptr, ptr %4, align 4, !dbg !440
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !441
  %13 = load i32, ptr %6, align 4, !dbg !442
  store i32 %13, ptr %8, align 4, !dbg !443
  %14 = load i32, ptr %7, align 4, !dbg !443
  %15 = load i32, ptr %8, align 4, !dbg !443
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !443
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !443
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !443
  br i1 %18, label %20, label %19, !dbg !443

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !443
  br label %20, !dbg !443

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !443
  store i8 %21, ptr %9, align 1, !dbg !443
  %22 = load i8, ptr %9, align 1, !dbg !443
  %23 = trunc i8 %22 to i1, !dbg !443
  call void asm sideeffect "", "~{memory}"() #5, !dbg !444, !srcloc !445
  %24 = load i32, ptr %7, align 4, !dbg !446
  ret i32 %24, !dbg !447
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !448 {
  ret void, !dbg !449
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !450 {
  ret void, !dbg !451
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !452 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !455, !DIExpression(), !456)
  ret void, !dbg !457
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !458 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !459, !DIExpression(), !460)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !461, !DIExpression(), !462)
  %5 = load ptr, ptr %3, align 4, !dbg !463
  %6 = load i32, ptr %4, align 4, !dbg !464
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !465
  ret void, !dbg !466
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !467 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !468, !DIExpression(), !469)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !470, !DIExpression(), !471)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !472, !srcloc !473
    #dbg_declare(ptr %5, !474, !DIExpression(), !475)
  %8 = load ptr, ptr %3, align 4, !dbg !476
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !477
  %10 = load i32, ptr %4, align 4, !dbg !478
  store i32 %10, ptr %6, align 4, !dbg !479
  %11 = load i32, ptr %6, align 4, !dbg !479
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !479
  store i32 %12, ptr %7, align 4, !dbg !479
  %13 = load i32, ptr %7, align 4, !dbg !479
  store i32 %13, ptr %5, align 4, !dbg !475
  call void asm sideeffect "", "~{memory}"() #5, !dbg !480, !srcloc !481
  %14 = load i32, ptr %5, align 4, !dbg !482
  ret i32 %14, !dbg !483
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 107, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/semaphore.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!17, !24, !29, !34, !40, !45, !48, !53, !0, !66}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 200, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 25)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 32)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 440, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 55)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 208, elements: !38)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!38 = !{!39}
!39 = !DISubrange(count: 26)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 127, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 17)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !19, line: 127, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 136, elements: !43)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !19, line: 128, type: !50, isLocal: true, isDefinition: true)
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
!62 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !62, line: 33, size: 32, align: 32, elements: !64)
!64 = !{!65}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !63, file: !62, line: 34, baseType: !6, size: 32)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 108, type: !6, isLocal: true, isDefinition: true)
!68 = !{i32 7, !"Dwarf Version", i32 5}
!69 = !{i32 2, !"Debug Info Version", i32 3}
!70 = !{i32 1, !"wchar_size", i32 4}
!71 = !{i32 1, !"min_enum_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"frame-pointer", i32 2}
!75 = !{!"Debian clang version 19.1.7 (3+b1)"}
!76 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 60, type: !77, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!77 = !DISubroutineType(types: !78)
!78 = !{null}
!79 = !DILocation(line: 62, column: 1, scope: !76)
!80 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 69, type: !77, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!81 = !DILocation(line: 71, column: 1, scope: !80)
!82 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 111, type: !83, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!83 = !DISubroutineType(types: !84)
!84 = !{null, !6}
!85 = !{}
!86 = !DILocalVariable(name: "tid", arg: 1, scope: !82, file: !19, line: 111, type: !6)
!87 = !DILocation(line: 111, column: 21, scope: !82)
!88 = !DILocation(line: 113, column: 5, scope: !82)
!89 = !DILocation(line: 113, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !82, file: !19, line: 113, column: 5)
!91 = !DILocation(line: 113, column: 5, scope: !92)
!92 = distinct !DILexicalBlock(scope: !90, file: !19, line: 113, column: 5)
!93 = !DILocation(line: 113, column: 5, scope: !94)
!94 = distinct !DILexicalBlock(scope: !92, file: !19, line: 113, column: 5)
!95 = !DILocation(line: 114, column: 11, scope: !82)
!96 = !DILocation(line: 115, column: 11, scope: !82)
!97 = !DILocation(line: 116, column: 1, scope: !82)
!98 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 118, type: !83, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!99 = !DILocalVariable(name: "tid", arg: 1, scope: !98, file: !19, line: 118, type: !6)
!100 = !DILocation(line: 118, column: 21, scope: !98)
!101 = !DILocation(line: 120, column: 5, scope: !98)
!102 = !DILocation(line: 120, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !98, file: !19, line: 120, column: 5)
!104 = !DILocation(line: 120, column: 5, scope: !105)
!105 = distinct !DILexicalBlock(scope: !103, file: !19, line: 120, column: 5)
!106 = !DILocation(line: 120, column: 5, scope: !107)
!107 = distinct !DILexicalBlock(scope: !105, file: !19, line: 120, column: 5)
!108 = !DILocalVariable(name: "a", scope: !98, file: !19, line: 121, type: !12)
!109 = !DILocation(line: 121, column: 14, scope: !98)
!110 = !DILocation(line: 121, column: 19, scope: !98)
!111 = !DILocation(line: 121, column: 29, scope: !98)
!112 = !DILocation(line: 121, column: 26, scope: !98)
!113 = !DILocation(line: 122, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !115, file: !19, line: 122, column: 5)
!115 = distinct !DILexicalBlock(scope: !98, file: !19, line: 122, column: 5)
!116 = !DILocation(line: 122, column: 5, scope: !115)
!117 = !DILocation(line: 123, column: 1, scope: !98)
!118 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 125, type: !77, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!119 = !DILocation(line: 127, column: 5, scope: !120)
!120 = distinct !DILexicalBlock(scope: !121, file: !19, line: 127, column: 5)
!121 = distinct !DILexicalBlock(scope: !118, file: !19, line: 127, column: 5)
!122 = !DILocation(line: 127, column: 5, scope: !121)
!123 = !DILocation(line: 128, column: 5, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !19, line: 128, column: 5)
!125 = distinct !DILexicalBlock(scope: !118, file: !19, line: 128, column: 5)
!126 = !DILocation(line: 128, column: 5, scope: !125)
!127 = !DILocation(line: 129, column: 1, scope: !118)
!128 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 155, type: !129, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!129 = !DISubroutineType(types: !130)
!130 = !{!131}
!131 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!132 = !DILocalVariable(name: "t", scope: !128, file: !19, line: 157, type: !133)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !134, size: 96, elements: !137)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !135, line: 27, baseType: !136)
!135 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!136 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!137 = !{!138}
!138 = !DISubrange(count: 3)
!139 = !DILocation(line: 157, column: 15, scope: !128)
!140 = !DILocation(line: 164, column: 5, scope: !128)
!141 = !DILocation(line: 166, column: 5, scope: !128)
!142 = !DILocalVariable(name: "i", scope: !143, file: !19, line: 167, type: !13)
!143 = distinct !DILexicalBlock(scope: !128, file: !19, line: 167, column: 5)
!144 = !DILocation(line: 167, column: 21, scope: !143)
!145 = !DILocation(line: 167, column: 10, scope: !143)
!146 = !DILocation(line: 167, column: 28, scope: !147)
!147 = distinct !DILexicalBlock(scope: !143, file: !19, line: 167, column: 5)
!148 = !DILocation(line: 167, column: 30, scope: !147)
!149 = !DILocation(line: 167, column: 5, scope: !143)
!150 = !DILocation(line: 168, column: 33, scope: !151)
!151 = distinct !DILexicalBlock(scope: !147, file: !19, line: 167, column: 47)
!152 = !DILocation(line: 168, column: 31, scope: !151)
!153 = !DILocation(line: 168, column: 56, scope: !151)
!154 = !DILocation(line: 168, column: 48, scope: !151)
!155 = !DILocation(line: 168, column: 15, scope: !151)
!156 = !DILocation(line: 169, column: 5, scope: !151)
!157 = !DILocation(line: 167, column: 43, scope: !147)
!158 = !DILocation(line: 167, column: 5, scope: !147)
!159 = distinct !{!159, !149, !160, !161}
!160 = !DILocation(line: 169, column: 5, scope: !143)
!161 = !{!"llvm.loop.mustprogress"}
!162 = !DILocation(line: 171, column: 5, scope: !128)
!163 = !DILocalVariable(name: "i", scope: !164, file: !19, line: 172, type: !13)
!164 = distinct !DILexicalBlock(scope: !128, file: !19, line: 172, column: 5)
!165 = !DILocation(line: 172, column: 21, scope: !164)
!166 = !DILocation(line: 172, column: 10, scope: !164)
!167 = !DILocation(line: 172, column: 35, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !19, line: 172, column: 5)
!169 = !DILocation(line: 172, column: 37, scope: !168)
!170 = !DILocation(line: 172, column: 5, scope: !164)
!171 = !DILocation(line: 173, column: 33, scope: !172)
!172 = distinct !DILexicalBlock(scope: !168, file: !19, line: 172, column: 54)
!173 = !DILocation(line: 173, column: 31, scope: !172)
!174 = !DILocation(line: 173, column: 56, scope: !172)
!175 = !DILocation(line: 173, column: 48, scope: !172)
!176 = !DILocation(line: 173, column: 15, scope: !172)
!177 = !DILocation(line: 174, column: 5, scope: !172)
!178 = !DILocation(line: 172, column: 50, scope: !168)
!179 = !DILocation(line: 172, column: 5, scope: !168)
!180 = distinct !{!180, !170, !181, !161}
!181 = !DILocation(line: 174, column: 5, scope: !164)
!182 = !DILocation(line: 176, column: 5, scope: !128)
!183 = !DILocation(line: 178, column: 5, scope: !128)
!184 = !DILocalVariable(name: "i", scope: !185, file: !19, line: 179, type: !13)
!185 = distinct !DILexicalBlock(scope: !128, file: !19, line: 179, column: 5)
!186 = !DILocation(line: 179, column: 21, scope: !185)
!187 = !DILocation(line: 179, column: 10, scope: !185)
!188 = !DILocation(line: 179, column: 28, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !19, line: 179, column: 5)
!190 = !DILocation(line: 179, column: 30, scope: !189)
!191 = !DILocation(line: 179, column: 5, scope: !185)
!192 = !DILocation(line: 180, column: 30, scope: !193)
!193 = distinct !DILexicalBlock(scope: !189, file: !19, line: 179, column: 47)
!194 = !DILocation(line: 180, column: 28, scope: !193)
!195 = !DILocation(line: 180, column: 15, scope: !193)
!196 = !DILocation(line: 181, column: 5, scope: !193)
!197 = !DILocation(line: 179, column: 43, scope: !189)
!198 = !DILocation(line: 179, column: 5, scope: !189)
!199 = distinct !{!199, !191, !200, !161}
!200 = !DILocation(line: 181, column: 5, scope: !185)
!201 = !DILocation(line: 188, column: 5, scope: !128)
!202 = !DILocation(line: 189, column: 5, scope: !128)
!203 = !DILocation(line: 191, column: 5, scope: !128)
!204 = distinct !DISubprogram(name: "init", scope: !55, file: !55, line: 24, type: !77, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!205 = !DILocation(line: 26, column: 5, scope: !204)
!206 = !DILocation(line: 27, column: 1, scope: !204)
!207 = distinct !DISubprogram(name: "verification_loop_bound", scope: !208, file: !208, line: 79, type: !83, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!208 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!209 = !DILocalVariable(name: "bound", arg: 1, scope: !207, file: !208, line: 79, type: !6)
!210 = !DILocation(line: 79, column: 35, scope: !207)
!211 = !DILocation(line: 81, column: 27, scope: !207)
!212 = !DILocation(line: 81, column: 5, scope: !207)
!213 = !DILocation(line: 82, column: 1, scope: !207)
!214 = distinct !DISubprogram(name: "writer", scope: !19, file: !19, line: 134, type: !215, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!215 = !DISubroutineType(types: !216)
!216 = !{!5, !5}
!217 = !DILocalVariable(name: "arg", arg: 1, scope: !214, file: !19, line: 134, type: !5)
!218 = !DILocation(line: 134, column: 14, scope: !214)
!219 = !DILocalVariable(name: "tid", scope: !214, file: !19, line: 136, type: !6)
!220 = !DILocation(line: 136, column: 15, scope: !214)
!221 = !DILocation(line: 136, column: 44, scope: !214)
!222 = !DILocation(line: 136, column: 32, scope: !214)
!223 = !DILocation(line: 137, column: 20, scope: !214)
!224 = !DILocation(line: 137, column: 5, scope: !214)
!225 = !DILocation(line: 138, column: 15, scope: !214)
!226 = !DILocation(line: 138, column: 5, scope: !214)
!227 = !DILocation(line: 139, column: 20, scope: !214)
!228 = !DILocation(line: 139, column: 5, scope: !214)
!229 = !DILocation(line: 140, column: 5, scope: !214)
!230 = distinct !DISubprogram(name: "reader", scope: !19, file: !19, line: 144, type: !215, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!231 = !DILocalVariable(name: "arg", arg: 1, scope: !230, file: !19, line: 144, type: !5)
!232 = !DILocation(line: 144, column: 14, scope: !230)
!233 = !DILocalVariable(name: "tid", scope: !230, file: !19, line: 146, type: !6)
!234 = !DILocation(line: 146, column: 15, scope: !230)
!235 = !DILocation(line: 146, column: 44, scope: !230)
!236 = !DILocation(line: 146, column: 32, scope: !230)
!237 = !DILocation(line: 147, column: 20, scope: !230)
!238 = !DILocation(line: 147, column: 5, scope: !230)
!239 = !DILocation(line: 148, column: 15, scope: !230)
!240 = !DILocation(line: 148, column: 5, scope: !230)
!241 = !DILocation(line: 149, column: 20, scope: !230)
!242 = !DILocation(line: 149, column: 5, scope: !230)
!243 = !DILocation(line: 151, column: 5, scope: !230)
!244 = distinct !DISubprogram(name: "semaphore_init", scope: !57, file: !57, line: 40, type: !245, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!245 = !DISubroutineType(types: !246)
!246 = !{null, !247, !6}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!248 = !DILocalVariable(name: "s", arg: 1, scope: !244, file: !57, line: 40, type: !247)
!249 = !DILocation(line: 40, column: 29, scope: !244)
!250 = !DILocalVariable(name: "n", arg: 2, scope: !244, file: !57, line: 40, type: !6)
!251 = !DILocation(line: 40, column: 42, scope: !244)
!252 = !DILocation(line: 42, column: 22, scope: !244)
!253 = !DILocation(line: 42, column: 25, scope: !244)
!254 = !DILocation(line: 42, column: 28, scope: !244)
!255 = !DILocation(line: 42, column: 5, scope: !244)
!256 = !DILocation(line: 43, column: 1, scope: !244)
!257 = distinct !DISubprogram(name: "writer_acquire", scope: !55, file: !55, line: 30, type: !83, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!258 = !DILocalVariable(name: "tid", arg: 1, scope: !257, file: !55, line: 30, type: !6)
!259 = !DILocation(line: 30, column: 26, scope: !257)
!260 = !DILocation(line: 32, column: 5, scope: !257)
!261 = !DILocation(line: 32, column: 5, scope: !262)
!262 = distinct !DILexicalBlock(scope: !257, file: !55, line: 32, column: 5)
!263 = !DILocation(line: 32, column: 5, scope: !264)
!264 = distinct !DILexicalBlock(scope: !262, file: !55, line: 32, column: 5)
!265 = !DILocation(line: 32, column: 5, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !55, line: 32, column: 5)
!267 = !DILocation(line: 33, column: 5, scope: !257)
!268 = !DILocation(line: 34, column: 1, scope: !257)
!269 = distinct !DISubprogram(name: "semaphore_acquire", scope: !57, file: !57, line: 55, type: !245, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!270 = !DILocalVariable(name: "s", arg: 1, scope: !269, file: !57, line: 55, type: !247)
!271 = !DILocation(line: 55, column: 32, scope: !269)
!272 = !DILocalVariable(name: "i", arg: 2, scope: !269, file: !57, line: 55, type: !6)
!273 = !DILocation(line: 55, column: 45, scope: !269)
!274 = !DILocation(line: 60, column: 33, scope: !269)
!275 = !DILocation(line: 60, column: 36, scope: !269)
!276 = !DILocation(line: 60, column: 39, scope: !269)
!277 = !DILocation(line: 60, column: 42, scope: !269)
!278 = !DILocation(line: 60, column: 5, scope: !269)
!279 = !DILocation(line: 61, column: 1, scope: !269)
!280 = distinct !DISubprogram(name: "writer_release", scope: !55, file: !55, line: 37, type: !83, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!281 = !DILocalVariable(name: "tid", arg: 1, scope: !280, file: !55, line: 37, type: !6)
!282 = !DILocation(line: 37, column: 26, scope: !280)
!283 = !DILocation(line: 39, column: 5, scope: !280)
!284 = !DILocation(line: 39, column: 5, scope: !285)
!285 = distinct !DILexicalBlock(scope: !280, file: !55, line: 39, column: 5)
!286 = !DILocation(line: 39, column: 5, scope: !287)
!287 = distinct !DILexicalBlock(scope: !285, file: !55, line: 39, column: 5)
!288 = !DILocation(line: 39, column: 5, scope: !289)
!289 = distinct !DILexicalBlock(scope: !287, file: !55, line: 39, column: 5)
!290 = !DILocation(line: 40, column: 5, scope: !280)
!291 = !DILocation(line: 41, column: 1, scope: !280)
!292 = distinct !DISubprogram(name: "semaphore_release", scope: !57, file: !57, line: 88, type: !245, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!293 = !DILocalVariable(name: "s", arg: 1, scope: !292, file: !57, line: 88, type: !247)
!294 = !DILocation(line: 88, column: 32, scope: !292)
!295 = !DILocalVariable(name: "i", arg: 2, scope: !292, file: !57, line: 88, type: !6)
!296 = !DILocation(line: 88, column: 45, scope: !292)
!297 = !DILocation(line: 90, column: 24, scope: !292)
!298 = !DILocation(line: 90, column: 27, scope: !292)
!299 = !DILocation(line: 90, column: 30, scope: !292)
!300 = !DILocation(line: 90, column: 5, scope: !292)
!301 = !DILocation(line: 91, column: 1, scope: !292)
!302 = distinct !DISubprogram(name: "reader_acquire", scope: !55, file: !55, line: 43, type: !83, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!303 = !DILocalVariable(name: "tid", arg: 1, scope: !302, file: !55, line: 43, type: !6)
!304 = !DILocation(line: 43, column: 26, scope: !302)
!305 = !DILocation(line: 45, column: 5, scope: !302)
!306 = !DILocation(line: 45, column: 5, scope: !307)
!307 = distinct !DILexicalBlock(scope: !302, file: !55, line: 45, column: 5)
!308 = !DILocation(line: 45, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !307, file: !55, line: 45, column: 5)
!310 = !DILocation(line: 45, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !309, file: !55, line: 45, column: 5)
!312 = !DILocation(line: 46, column: 5, scope: !302)
!313 = !DILocation(line: 47, column: 1, scope: !302)
!314 = distinct !DISubprogram(name: "reader_release", scope: !55, file: !55, line: 50, type: !83, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !85)
!315 = !DILocalVariable(name: "tid", arg: 1, scope: !314, file: !55, line: 50, type: !6)
!316 = !DILocation(line: 50, column: 26, scope: !314)
!317 = !DILocation(line: 52, column: 5, scope: !314)
!318 = !DILocation(line: 52, column: 5, scope: !319)
!319 = distinct !DILexicalBlock(scope: !314, file: !55, line: 52, column: 5)
!320 = !DILocation(line: 52, column: 5, scope: !321)
!321 = distinct !DILexicalBlock(scope: !319, file: !55, line: 52, column: 5)
!322 = !DILocation(line: 52, column: 5, scope: !323)
!323 = distinct !DILexicalBlock(scope: !321, file: !55, line: 52, column: 5)
!324 = !DILocation(line: 53, column: 5, scope: !314)
!325 = !DILocation(line: 54, column: 1, scope: !314)
!326 = distinct !DISubprogram(name: "vatomic32_write", scope: !327, file: !327, line: 433, type: !328, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!327 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!328 = !DISubroutineType(types: !329)
!329 = !{null, !330, !6}
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!331 = !DILocalVariable(name: "a", arg: 1, scope: !326, file: !327, line: 433, type: !330)
!332 = !DILocation(line: 433, column: 30, scope: !326)
!333 = !DILocalVariable(name: "v", arg: 2, scope: !326, file: !327, line: 433, type: !6)
!334 = !DILocation(line: 433, column: 43, scope: !326)
!335 = !DILocation(line: 435, column: 5, scope: !326)
!336 = !{i64 2147941709}
!337 = !DILocation(line: 436, column: 23, scope: !326)
!338 = !DILocation(line: 436, column: 26, scope: !326)
!339 = !DILocation(line: 436, column: 30, scope: !326)
!340 = !DILocation(line: 436, column: 5, scope: !326)
!341 = !DILocation(line: 437, column: 5, scope: !326)
!342 = !{i64 2147941755}
!343 = !DILocation(line: 438, column: 1, scope: !326)
!344 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !345, file: !345, line: 5629, type: !346, scopeLine: 5630, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!345 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!346 = !DISubroutineType(types: !347)
!347 = !{!6, !330, !6, !6}
!348 = !DILocalVariable(name: "a", arg: 1, scope: !344, file: !345, line: 5629, type: !330)
!349 = !DILocation(line: 5629, column: 41, scope: !344)
!350 = !DILocalVariable(name: "c", arg: 2, scope: !344, file: !345, line: 5629, type: !6)
!351 = !DILocation(line: 5629, column: 54, scope: !344)
!352 = !DILocalVariable(name: "v", arg: 3, scope: !344, file: !345, line: 5629, type: !6)
!353 = !DILocation(line: 5629, column: 67, scope: !344)
!354 = !DILocalVariable(name: "cur", scope: !344, file: !345, line: 5631, type: !6)
!355 = !DILocation(line: 5631, column: 15, scope: !344)
!356 = !DILocalVariable(name: "old", scope: !344, file: !345, line: 5632, type: !6)
!357 = !DILocation(line: 5632, column: 15, scope: !344)
!358 = !DILocation(line: 5632, column: 40, scope: !344)
!359 = !DILocation(line: 5632, column: 21, scope: !344)
!360 = !DILocation(line: 5633, column: 5, scope: !344)
!361 = !DILocation(line: 5634, column: 15, scope: !362)
!362 = distinct !DILexicalBlock(scope: !344, file: !345, line: 5633, column: 8)
!363 = !DILocation(line: 5634, column: 13, scope: !362)
!364 = !DILocation(line: 5635, column: 9, scope: !362)
!365 = !DILocation(line: 5635, column: 18, scope: !362)
!366 = !DILocation(line: 5635, column: 25, scope: !362)
!367 = !DILocation(line: 5635, column: 22, scope: !362)
!368 = !DILocation(line: 5635, column: 16, scope: !362)
!369 = !DILocation(line: 5636, column: 43, scope: !370)
!370 = distinct !DILexicalBlock(scope: !362, file: !345, line: 5635, column: 29)
!371 = !DILocation(line: 5636, column: 46, scope: !370)
!372 = !DILocation(line: 5636, column: 19, scope: !370)
!373 = !DILocation(line: 5636, column: 17, scope: !370)
!374 = distinct !{!374, !364, !375, !161}
!375 = !DILocation(line: 5637, column: 9, scope: !362)
!376 = !DILocation(line: 5638, column: 5, scope: !362)
!377 = !DILocation(line: 5638, column: 43, scope: !344)
!378 = !DILocation(line: 5638, column: 46, scope: !344)
!379 = !DILocation(line: 5638, column: 51, scope: !344)
!380 = !DILocation(line: 5638, column: 57, scope: !344)
!381 = !DILocation(line: 5638, column: 55, scope: !344)
!382 = !DILocation(line: 5638, column: 21, scope: !344)
!383 = !DILocation(line: 5638, column: 19, scope: !344)
!384 = !DILocation(line: 5638, column: 64, scope: !344)
!385 = !DILocation(line: 5638, column: 61, scope: !344)
!386 = distinct !{!386, !360, !387, !161}
!387 = !DILocation(line: 5638, column: 67, scope: !344)
!388 = !DILocation(line: 5639, column: 12, scope: !344)
!389 = !DILocation(line: 5639, column: 5, scope: !344)
!390 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !327, file: !327, line: 201, type: !391, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!391 = !DISubroutineType(types: !392)
!392 = !{!6, !330}
!393 = !DILocalVariable(name: "a", arg: 1, scope: !390, file: !327, line: 201, type: !330)
!394 = !DILocation(line: 201, column: 33, scope: !390)
!395 = !DILocation(line: 203, column: 5, scope: !390)
!396 = !{i64 2147940365}
!397 = !DILocalVariable(name: "tmp", scope: !390, file: !327, line: 204, type: !6)
!398 = !DILocation(line: 204, column: 15, scope: !390)
!399 = !DILocation(line: 205, column: 10, scope: !390)
!400 = !DILocation(line: 205, column: 13, scope: !390)
!401 = !DILocation(line: 204, column: 32, scope: !390)
!402 = !DILocation(line: 206, column: 5, scope: !390)
!403 = !{i64 2147940411}
!404 = !DILocation(line: 207, column: 12, scope: !390)
!405 = !DILocation(line: 207, column: 5, scope: !390)
!406 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !345, file: !345, line: 4268, type: !407, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!407 = !DISubroutineType(types: !408)
!408 = !{!6, !330, !6}
!409 = !DILocalVariable(name: "a", arg: 1, scope: !406, file: !345, line: 4268, type: !330)
!410 = !DILocation(line: 4268, column: 38, scope: !406)
!411 = !DILocalVariable(name: "c", arg: 2, scope: !406, file: !345, line: 4268, type: !6)
!412 = !DILocation(line: 4268, column: 51, scope: !406)
!413 = !DILocalVariable(name: "cur", scope: !406, file: !345, line: 4270, type: !6)
!414 = !DILocation(line: 4270, column: 15, scope: !406)
!415 = !DILocation(line: 4271, column: 5, scope: !416)
!416 = distinct !DILexicalBlock(scope: !406, file: !345, line: 4271, column: 5)
!417 = !DILocation(line: 4271, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !416, file: !345, line: 4271, column: 5)
!419 = !DILocation(line: 4272, column: 9, scope: !420)
!420 = distinct !DILexicalBlock(scope: !418, file: !345, line: 4271, column: 59)
!421 = !DILocation(line: 4272, column: 9, scope: !422)
!422 = distinct !DILexicalBlock(scope: !420, file: !345, line: 4272, column: 9)
!423 = !DILocation(line: 4273, column: 5, scope: !420)
!424 = distinct !{!424, !415, !425, !161}
!425 = !DILocation(line: 4273, column: 5, scope: !416)
!426 = !DILocation(line: 4274, column: 12, scope: !406)
!427 = !DILocation(line: 4274, column: 5, scope: !406)
!428 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !327, file: !327, line: 1110, type: !346, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!429 = !DILocalVariable(name: "a", arg: 1, scope: !428, file: !327, line: 1110, type: !330)
!430 = !DILocation(line: 1110, column: 36, scope: !428)
!431 = !DILocalVariable(name: "e", arg: 2, scope: !428, file: !327, line: 1110, type: !6)
!432 = !DILocation(line: 1110, column: 49, scope: !428)
!433 = !DILocalVariable(name: "v", arg: 3, scope: !428, file: !327, line: 1110, type: !6)
!434 = !DILocation(line: 1110, column: 62, scope: !428)
!435 = !DILocalVariable(name: "exp", scope: !428, file: !327, line: 1112, type: !6)
!436 = !DILocation(line: 1112, column: 15, scope: !428)
!437 = !DILocation(line: 1112, column: 32, scope: !428)
!438 = !DILocation(line: 1113, column: 5, scope: !428)
!439 = !{i64 2147945561}
!440 = !DILocation(line: 1114, column: 34, scope: !428)
!441 = !DILocation(line: 1114, column: 37, scope: !428)
!442 = !DILocation(line: 1114, column: 58, scope: !428)
!443 = !DILocation(line: 1114, column: 5, scope: !428)
!444 = !DILocation(line: 1117, column: 5, scope: !428)
!445 = !{i64 2147945615}
!446 = !DILocation(line: 1118, column: 12, scope: !428)
!447 = !DILocation(line: 1118, column: 5, scope: !428)
!448 = distinct !DISubprogram(name: "verification_loop_begin", scope: !208, file: !208, line: 28, type: !77, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!449 = !DILocation(line: 31, column: 1, scope: !448)
!450 = distinct !DISubprogram(name: "verification_spin_start", scope: !208, file: !208, line: 33, type: !77, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!451 = !DILocation(line: 36, column: 1, scope: !450)
!452 = distinct !DISubprogram(name: "verification_spin_end", scope: !208, file: !208, line: 38, type: !453, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !131}
!455 = !DILocalVariable(name: "v", arg: 1, scope: !452, file: !208, line: 38, type: !131)
!456 = !DILocation(line: 38, column: 27, scope: !452)
!457 = !DILocation(line: 41, column: 1, scope: !452)
!458 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !345, file: !345, line: 2304, type: !328, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!459 = !DILocalVariable(name: "a", arg: 1, scope: !458, file: !345, line: 2304, type: !330)
!460 = !DILocation(line: 2304, column: 32, scope: !458)
!461 = !DILocalVariable(name: "v", arg: 2, scope: !458, file: !345, line: 2304, type: !6)
!462 = !DILocation(line: 2304, column: 45, scope: !458)
!463 = !DILocation(line: 2306, column: 33, scope: !458)
!464 = !DILocation(line: 2306, column: 36, scope: !458)
!465 = !DILocation(line: 2306, column: 11, scope: !458)
!466 = !DILocation(line: 2307, column: 1, scope: !458)
!467 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !327, file: !327, line: 2431, type: !407, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !85)
!468 = !DILocalVariable(name: "a", arg: 1, scope: !467, file: !327, line: 2431, type: !330)
!469 = !DILocation(line: 2431, column: 36, scope: !467)
!470 = !DILocalVariable(name: "v", arg: 2, scope: !467, file: !327, line: 2431, type: !6)
!471 = !DILocation(line: 2431, column: 49, scope: !467)
!472 = !DILocation(line: 2433, column: 5, scope: !467)
!473 = !{i64 2147952821}
!474 = !DILocalVariable(name: "tmp", scope: !467, file: !327, line: 2434, type: !6)
!475 = !DILocation(line: 2434, column: 15, scope: !467)
!476 = !DILocation(line: 2435, column: 10, scope: !467)
!477 = !DILocation(line: 2435, column: 13, scope: !467)
!478 = !DILocation(line: 2435, column: 17, scope: !467)
!479 = !DILocation(line: 2434, column: 32, scope: !467)
!480 = !DILocation(line: 2436, column: 5, scope: !467)
!481 = !{i64 2147952867}
!482 = !DILocation(line: 2437, column: 12, scope: !467)
!483 = !DILocation(line: 2437, column: 5, scope: !467)
