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
@.str.2 = private unnamed_addr constant [55 x i8] c"/opt/libvsync/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !30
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
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 122, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !114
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
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 127, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !120
  unreachable, !dbg !120

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !124
  %8 = icmp eq i32 %7, 2, !dbg !124
  br i1 %8, label %9, label %10, !dbg !127

9:                                                ; preds = %6
  br label %11, !dbg !127

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !124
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
  call void @verification_loop_bound(i32 noundef 3), !dbg !141
    #dbg_declare(ptr %3, !142, !DIExpression(), !144)
  store i64 0, ptr %3, align 8, !dbg !144
  br label %6, !dbg !145

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !146
  %8 = icmp ult i64 %7, 2, !dbg !148
  br i1 %8, label %9, label %18, !dbg !149

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !150
  %11 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %10, !dbg !152
  %12 = load i64, ptr %3, align 8, !dbg !153
  %13 = inttoptr i64 %12 to ptr, !dbg !154
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !155
  br label %15, !dbg !156

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !157
  %17 = add i64 %16, 1, !dbg !157
  store i64 %17, ptr %3, align 8, !dbg !157
  br label %6, !dbg !158, !llvm.loop !159

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 4), !dbg !162
    #dbg_declare(ptr %4, !163, !DIExpression(), !165)
  store i64 2, ptr %4, align 8, !dbg !165
  br label %19, !dbg !166

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !167
  %21 = icmp ult i64 %20, 3, !dbg !169
  br i1 %21, label %22, label %31, !dbg !170

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !171
  %24 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %23, !dbg !173
  %25 = load i64, ptr %4, align 8, !dbg !174
  %26 = inttoptr i64 %25 to ptr, !dbg !175
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !176
  br label %28, !dbg !177

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !178
  %30 = add i64 %29, 1, !dbg !178
  store i64 %30, ptr %4, align 8, !dbg !178
  br label %19, !dbg !179, !llvm.loop !180

31:                                               ; preds = %19
  call void @post(), !dbg !182
  call void @verification_loop_bound(i32 noundef 4), !dbg !183
    #dbg_declare(ptr %5, !184, !DIExpression(), !186)
  store i64 0, ptr %5, align 8, !dbg !186
  br label %32, !dbg !187

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !188
  %34 = icmp ult i64 %33, 3, !dbg !190
  br i1 %34, label %35, label %43, !dbg !191

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !192
  %37 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %36, !dbg !194
  %38 = load i64, ptr %37, align 8, !dbg !194
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !195
  br label %40, !dbg !196

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !197
  %42 = add i64 %41, 1, !dbg !197
  store i64 %42, ptr %5, align 8, !dbg !197
  br label %32, !dbg !198, !llvm.loop !199

43:                                               ; preds = %32
  call void @check(), !dbg !201
  call void @fini(), !dbg !202
  ret i32 0, !dbg !203
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !204 {
  call void @semaphore_init(ptr noundef @g_semaphore, i32 noundef 3), !dbg !205
  ret void, !dbg !206
}

; Function Attrs: noinline nounwind optnone uwtable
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

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !214 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
    #dbg_declare(ptr %3, !219, !DIExpression(), !220)
  %4 = load ptr, ptr %2, align 8, !dbg !221
  %5 = ptrtoint ptr %4 to i64, !dbg !222
  %6 = trunc i64 %5 to i32, !dbg !223
  store i32 %6, ptr %3, align 4, !dbg !220
  %7 = load i32, ptr %3, align 4, !dbg !224
  call void @writer_acquire(i32 noundef %7), !dbg !225
  %8 = load i32, ptr %3, align 4, !dbg !226
  call void @writer_cs(i32 noundef %8), !dbg !227
  %9 = load i32, ptr %3, align 4, !dbg !228
  call void @writer_release(i32 noundef %9), !dbg !229
  ret ptr null, !dbg !230
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !231 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !232, !DIExpression(), !233)
    #dbg_declare(ptr %3, !234, !DIExpression(), !235)
  %4 = load ptr, ptr %2, align 8, !dbg !236
  %5 = ptrtoint ptr %4 to i64, !dbg !237
  %6 = trunc i64 %5 to i32, !dbg !238
  store i32 %6, ptr %3, align 4, !dbg !235
  %7 = load i32, ptr %3, align 4, !dbg !239
  call void @reader_acquire(i32 noundef %7), !dbg !240
  %8 = load i32, ptr %3, align 4, !dbg !241
  call void @reader_cs(i32 noundef %8), !dbg !242
  %9 = load i32, ptr %3, align 4, !dbg !243
  call void @reader_release(i32 noundef %9), !dbg !244
  ret ptr null, !dbg !245
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_init(ptr noundef %0, i32 noundef %1) #0 !dbg !246 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !250, !DIExpression(), !251)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !252, !DIExpression(), !253)
  %5 = load ptr, ptr %3, align 8, !dbg !254
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !255
  %7 = load i32, ptr %4, align 4, !dbg !256
  call void @vatomic32_write(ptr noundef %6, i32 noundef %7), !dbg !257
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !259 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !260, !DIExpression(), !261)
  br label %3, !dbg !262

3:                                                ; preds = %1
  br label %4, !dbg !263

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !265
  br label %6, !dbg !265

6:                                                ; preds = %4
  br label %7, !dbg !267

7:                                                ; preds = %6
  br label %8, !dbg !265

8:                                                ; preds = %7
  br label %9, !dbg !263

9:                                                ; preds = %8
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 3), !dbg !269
  ret void, !dbg !270
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !271 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !272, !DIExpression(), !273)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !274, !DIExpression(), !275)
  %5 = load ptr, ptr %3, align 8, !dbg !276
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !277
  %7 = load i32, ptr %4, align 4, !dbg !278
  %8 = load i32, ptr %4, align 4, !dbg !279
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !280
  ret void, !dbg !281
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !282 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !283, !DIExpression(), !284)
  br label %3, !dbg !285

3:                                                ; preds = %1
  br label %4, !dbg !286

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !288
  br label %6, !dbg !288

6:                                                ; preds = %4
  br label %7, !dbg !290

7:                                                ; preds = %6
  br label %8, !dbg !288

8:                                                ; preds = %7
  br label %9, !dbg !286

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 3), !dbg !292
  ret void, !dbg !293
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !294 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !295, !DIExpression(), !296)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !297, !DIExpression(), !298)
  %5 = load ptr, ptr %3, align 8, !dbg !299
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !300
  %7 = load i32, ptr %4, align 4, !dbg !301
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !302
  ret void, !dbg !303
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !304 {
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
  call void @semaphore_acquire(ptr noundef @g_semaphore, i32 noundef 1), !dbg !314
  ret void, !dbg !315
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !316 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !317, !DIExpression(), !318)
  br label %3, !dbg !319

3:                                                ; preds = %1
  br label %4, !dbg !320

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !322
  br label %6, !dbg !322

6:                                                ; preds = %4
  br label %7, !dbg !324

7:                                                ; preds = %6
  br label %8, !dbg !322

8:                                                ; preds = %7
  br label %9, !dbg !320

9:                                                ; preds = %8
  call void @semaphore_release(ptr noundef @g_semaphore, i32 noundef 1), !dbg !326
  ret void, !dbg !327
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !328 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !333, !DIExpression(), !334)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !335, !DIExpression(), !336)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !337, !srcloc !338
  %6 = load ptr, ptr %3, align 8, !dbg !339
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !340
  %8 = load i32, ptr %4, align 4, !dbg !341
  store i32 %8, ptr %5, align 4, !dbg !342
  %9 = load i32, ptr %5, align 4, !dbg !342
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !342
  call void asm sideeffect "", "~{memory}"() #5, !dbg !343, !srcloc !344
  ret void, !dbg !345
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !346 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !350, !DIExpression(), !351)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !352, !DIExpression(), !353)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !354, !DIExpression(), !355)
    #dbg_declare(ptr %7, !356, !DIExpression(), !357)
  store i32 0, ptr %7, align 4, !dbg !357
    #dbg_declare(ptr %8, !358, !DIExpression(), !359)
  %9 = load ptr, ptr %4, align 8, !dbg !360
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !361
  store i32 %10, ptr %8, align 4, !dbg !359
  br label %11, !dbg !362

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !363
  store i32 %12, ptr %7, align 4, !dbg !365
  br label %13, !dbg !366

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !367
  %15 = load i32, ptr %5, align 4, !dbg !368
  %16 = icmp uge i32 %14, %15, !dbg !369
  %17 = xor i1 %16, true, !dbg !370
  br i1 %17, label %18, label %22, !dbg !366

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 8, !dbg !371
  %20 = load i32, ptr %7, align 4, !dbg !373
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !374
  store i32 %21, ptr %7, align 4, !dbg !375
  br label %13, !dbg !366, !llvm.loop !376

22:                                               ; preds = %13
  br label %23, !dbg !378

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 8, !dbg !379
  %25 = load i32, ptr %7, align 4, !dbg !380
  %26 = load i32, ptr %7, align 4, !dbg !381
  %27 = load i32, ptr %6, align 4, !dbg !382
  %28 = sub i32 %26, %27, !dbg !383
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !384
  store i32 %29, ptr %8, align 4, !dbg !385
  %30 = load i32, ptr %7, align 4, !dbg !386
  %31 = icmp ne i32 %29, %30, !dbg !387
  br i1 %31, label %11, label %32, !dbg !378, !llvm.loop !388

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !390
  ret i32 %33, !dbg !391
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !392 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !395, !DIExpression(), !396)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !397, !srcloc !398
    #dbg_declare(ptr %3, !399, !DIExpression(), !400)
  %5 = load ptr, ptr %2, align 8, !dbg !401
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !402
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !403
  store i32 %7, ptr %4, align 4, !dbg !403
  %8 = load i32, ptr %4, align 4, !dbg !403
  store i32 %8, ptr %3, align 4, !dbg !400
  call void asm sideeffect "", "~{memory}"() #5, !dbg !404, !srcloc !405
  %9 = load i32, ptr %3, align 4, !dbg !406
  ret i32 %9, !dbg !407
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !408 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !411, !DIExpression(), !412)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !413, !DIExpression(), !414)
    #dbg_declare(ptr %5, !415, !DIExpression(), !416)
  store i32 0, ptr %5, align 4, !dbg !416
  call void @verification_loop_begin(), !dbg !417
  br label %6, !dbg !417

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !419
  %7 = load ptr, ptr %3, align 8, !dbg !419
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !419
  store i32 %8, ptr %5, align 4, !dbg !419
  %9 = load i32, ptr %5, align 4, !dbg !419
  %10 = load i32, ptr %4, align 4, !dbg !419
  %11 = icmp eq i32 %9, %10, !dbg !419
  br i1 %11, label %12, label %13, !dbg !419

12:                                               ; preds = %6
  br label %14, !dbg !419

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !419
  br label %14, !dbg !419

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !419
  %16 = icmp ne i32 %15, 0, !dbg !417
  br i1 %16, label %17, label %21, !dbg !417

17:                                               ; preds = %14
  br label %18, !dbg !421

18:                                               ; preds = %17
  br label %19, !dbg !423

19:                                               ; preds = %18
  br label %20, !dbg !425

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !419
  br label %6, !dbg !419, !llvm.loop !426

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !428
  ret i32 %22, !dbg !429
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !430 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !431, !DIExpression(), !432)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !433, !DIExpression(), !434)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !435, !DIExpression(), !436)
    #dbg_declare(ptr %7, !437, !DIExpression(), !438)
  %10 = load i32, ptr %5, align 4, !dbg !439
  store i32 %10, ptr %7, align 4, !dbg !438
  call void asm sideeffect "", "~{memory}"() #5, !dbg !440, !srcloc !441
  %11 = load ptr, ptr %4, align 8, !dbg !442
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !443
  %13 = load i32, ptr %6, align 4, !dbg !444
  store i32 %13, ptr %8, align 4, !dbg !445
  %14 = load i32, ptr %7, align 4, !dbg !445
  %15 = load i32, ptr %8, align 4, !dbg !445
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !445
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !445
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !445
  br i1 %18, label %20, label %19, !dbg !445

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !445
  br label %20, !dbg !445

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !445
  store i8 %21, ptr %9, align 1, !dbg !445
  %22 = load i8, ptr %9, align 1, !dbg !445
  %23 = trunc i8 %22 to i1, !dbg !445
  call void asm sideeffect "", "~{memory}"() #5, !dbg !446, !srcloc !447
  %24 = load i32, ptr %7, align 4, !dbg !448
  ret i32 %24, !dbg !449
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !450 {
  ret void, !dbg !451
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !452 {
  ret void, !dbg !453
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !454 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !457, !DIExpression(), !458)
  ret void, !dbg !459
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !460 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !461, !DIExpression(), !462)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !463, !DIExpression(), !464)
  %5 = load ptr, ptr %3, align 8, !dbg !465
  %6 = load i32, ptr %4, align 4, !dbg !466
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !467
  ret void, !dbg !468
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !469 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !470, !DIExpression(), !471)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !472, !DIExpression(), !473)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !474, !srcloc !475
    #dbg_declare(ptr %5, !476, !DIExpression(), !477)
  %8 = load ptr, ptr %3, align 8, !dbg !478
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !479
  %10 = load i32, ptr %4, align 4, !dbg !480
  store i32 %10, ptr %6, align 4, !dbg !481
  %11 = load i32, ptr %6, align 4, !dbg !481
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !481
  store i32 %12, ptr %7, align 4, !dbg !481
  %13 = load i32, ptr %7, align 4, !dbg !481
  store i32 %13, ptr %5, align 4, !dbg !477
  call void asm sideeffect "", "~{memory}"() #5, !dbg !482, !srcloc !483
  %14 = load i32, ptr %5, align 4, !dbg !484
  ret i32 %14, !dbg !485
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 107, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/semaphore.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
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
!17 = !{!18, !25, !30, !35, !41, !46, !49, !54, !0, !67}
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
!55 = distinct !DIGlobalVariable(name: "g_semaphore", scope: !2, file: !56, line: 20, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/semaphore.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "597695a1dbbdc66227afa3f582cbd0cc")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "semaphore_t", file: !58, line: 23, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/semaphore.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bacec207ec49ce6e19e7aeaabf30f612")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "semaphore_s", file: !58, line: 21, size: 32, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !59, file: !58, line: 22, baseType: !62, size: 32, align: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !63, line: 35, baseType: !64)
!63 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !63, line: 33, size: 32, align: 32, elements: !65)
!65 = !{!66}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !64, file: !63, line: 34, baseType: !6, size: 32)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 108, type: !6, isLocal: true, isDefinition: true)
!69 = !{i32 7, !"Dwarf Version", i32 5}
!70 = !{i32 2, !"Debug Info Version", i32 3}
!71 = !{i32 1, !"wchar_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 7, !"frame-pointer", i32 1}
!76 = !{!"Debian clang version 19.1.7 (3+b1)"}
!77 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 60, type: !78, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DISubroutineType(types: !79)
!79 = !{null}
!80 = !DILocation(line: 62, column: 1, scope: !77)
!81 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 69, type: !78, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!82 = !DILocation(line: 71, column: 1, scope: !81)
!83 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 111, type: !84, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!84 = !DISubroutineType(types: !85)
!85 = !{null, !6}
!86 = !{}
!87 = !DILocalVariable(name: "tid", arg: 1, scope: !83, file: !20, line: 111, type: !6)
!88 = !DILocation(line: 111, column: 21, scope: !83)
!89 = !DILocation(line: 113, column: 5, scope: !83)
!90 = !DILocation(line: 113, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !83, file: !20, line: 113, column: 5)
!92 = !DILocation(line: 113, column: 5, scope: !93)
!93 = distinct !DILexicalBlock(scope: !91, file: !20, line: 113, column: 5)
!94 = !DILocation(line: 113, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !93, file: !20, line: 113, column: 5)
!96 = !DILocation(line: 114, column: 11, scope: !83)
!97 = !DILocation(line: 115, column: 11, scope: !83)
!98 = !DILocation(line: 116, column: 1, scope: !83)
!99 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 118, type: !84, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!100 = !DILocalVariable(name: "tid", arg: 1, scope: !99, file: !20, line: 118, type: !6)
!101 = !DILocation(line: 118, column: 21, scope: !99)
!102 = !DILocation(line: 120, column: 5, scope: !99)
!103 = !DILocation(line: 120, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !99, file: !20, line: 120, column: 5)
!105 = !DILocation(line: 120, column: 5, scope: !106)
!106 = distinct !DILexicalBlock(scope: !104, file: !20, line: 120, column: 5)
!107 = !DILocation(line: 120, column: 5, scope: !108)
!108 = distinct !DILexicalBlock(scope: !106, file: !20, line: 120, column: 5)
!109 = !DILocalVariable(name: "a", scope: !99, file: !20, line: 121, type: !12)
!110 = !DILocation(line: 121, column: 14, scope: !99)
!111 = !DILocation(line: 121, column: 19, scope: !99)
!112 = !DILocation(line: 121, column: 29, scope: !99)
!113 = !DILocation(line: 121, column: 26, scope: !99)
!114 = !DILocation(line: 122, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !20, line: 122, column: 5)
!116 = distinct !DILexicalBlock(scope: !99, file: !20, line: 122, column: 5)
!117 = !DILocation(line: 122, column: 5, scope: !116)
!118 = !DILocation(line: 123, column: 1, scope: !99)
!119 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 125, type: !78, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!120 = !DILocation(line: 127, column: 5, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !20, line: 127, column: 5)
!122 = distinct !DILexicalBlock(scope: !119, file: !20, line: 127, column: 5)
!123 = !DILocation(line: 127, column: 5, scope: !122)
!124 = !DILocation(line: 128, column: 5, scope: !125)
!125 = distinct !DILexicalBlock(scope: !126, file: !20, line: 128, column: 5)
!126 = distinct !DILexicalBlock(scope: !119, file: !20, line: 128, column: 5)
!127 = !DILocation(line: 128, column: 5, scope: !126)
!128 = !DILocation(line: 129, column: 1, scope: !119)
!129 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 155, type: !130, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!130 = !DISubroutineType(types: !131)
!131 = !{!132}
!132 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!133 = !DILocalVariable(name: "t", scope: !129, file: !20, line: 157, type: !134)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !135, size: 192, elements: !137)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !136, line: 27, baseType: !16)
!136 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!137 = !{!138}
!138 = !DISubrange(count: 3)
!139 = !DILocation(line: 157, column: 15, scope: !129)
!140 = !DILocation(line: 164, column: 5, scope: !129)
!141 = !DILocation(line: 166, column: 5, scope: !129)
!142 = !DILocalVariable(name: "i", scope: !143, file: !20, line: 167, type: !13)
!143 = distinct !DILexicalBlock(scope: !129, file: !20, line: 167, column: 5)
!144 = !DILocation(line: 167, column: 21, scope: !143)
!145 = !DILocation(line: 167, column: 10, scope: !143)
!146 = !DILocation(line: 167, column: 28, scope: !147)
!147 = distinct !DILexicalBlock(scope: !143, file: !20, line: 167, column: 5)
!148 = !DILocation(line: 167, column: 30, scope: !147)
!149 = !DILocation(line: 167, column: 5, scope: !143)
!150 = !DILocation(line: 168, column: 33, scope: !151)
!151 = distinct !DILexicalBlock(scope: !147, file: !20, line: 167, column: 47)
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
!162 = !DILocation(line: 171, column: 5, scope: !129)
!163 = !DILocalVariable(name: "i", scope: !164, file: !20, line: 172, type: !13)
!164 = distinct !DILexicalBlock(scope: !129, file: !20, line: 172, column: 5)
!165 = !DILocation(line: 172, column: 21, scope: !164)
!166 = !DILocation(line: 172, column: 10, scope: !164)
!167 = !DILocation(line: 172, column: 35, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !20, line: 172, column: 5)
!169 = !DILocation(line: 172, column: 37, scope: !168)
!170 = !DILocation(line: 172, column: 5, scope: !164)
!171 = !DILocation(line: 173, column: 33, scope: !172)
!172 = distinct !DILexicalBlock(scope: !168, file: !20, line: 172, column: 54)
!173 = !DILocation(line: 173, column: 31, scope: !172)
!174 = !DILocation(line: 173, column: 56, scope: !172)
!175 = !DILocation(line: 173, column: 48, scope: !172)
!176 = !DILocation(line: 173, column: 15, scope: !172)
!177 = !DILocation(line: 174, column: 5, scope: !172)
!178 = !DILocation(line: 172, column: 50, scope: !168)
!179 = !DILocation(line: 172, column: 5, scope: !168)
!180 = distinct !{!180, !170, !181, !161}
!181 = !DILocation(line: 174, column: 5, scope: !164)
!182 = !DILocation(line: 176, column: 5, scope: !129)
!183 = !DILocation(line: 178, column: 5, scope: !129)
!184 = !DILocalVariable(name: "i", scope: !185, file: !20, line: 179, type: !13)
!185 = distinct !DILexicalBlock(scope: !129, file: !20, line: 179, column: 5)
!186 = !DILocation(line: 179, column: 21, scope: !185)
!187 = !DILocation(line: 179, column: 10, scope: !185)
!188 = !DILocation(line: 179, column: 28, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !20, line: 179, column: 5)
!190 = !DILocation(line: 179, column: 30, scope: !189)
!191 = !DILocation(line: 179, column: 5, scope: !185)
!192 = !DILocation(line: 180, column: 30, scope: !193)
!193 = distinct !DILexicalBlock(scope: !189, file: !20, line: 179, column: 47)
!194 = !DILocation(line: 180, column: 28, scope: !193)
!195 = !DILocation(line: 180, column: 15, scope: !193)
!196 = !DILocation(line: 181, column: 5, scope: !193)
!197 = !DILocation(line: 179, column: 43, scope: !189)
!198 = !DILocation(line: 179, column: 5, scope: !189)
!199 = distinct !{!199, !191, !200, !161}
!200 = !DILocation(line: 181, column: 5, scope: !185)
!201 = !DILocation(line: 188, column: 5, scope: !129)
!202 = !DILocation(line: 189, column: 5, scope: !129)
!203 = !DILocation(line: 191, column: 5, scope: !129)
!204 = distinct !DISubprogram(name: "init", scope: !56, file: !56, line: 24, type: !78, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!205 = !DILocation(line: 26, column: 5, scope: !204)
!206 = !DILocation(line: 27, column: 1, scope: !204)
!207 = distinct !DISubprogram(name: "verification_loop_bound", scope: !208, file: !208, line: 79, type: !84, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!208 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!209 = !DILocalVariable(name: "bound", arg: 1, scope: !207, file: !208, line: 79, type: !6)
!210 = !DILocation(line: 79, column: 35, scope: !207)
!211 = !DILocation(line: 81, column: 27, scope: !207)
!212 = !DILocation(line: 81, column: 5, scope: !207)
!213 = !DILocation(line: 82, column: 1, scope: !207)
!214 = distinct !DISubprogram(name: "writer", scope: !20, file: !20, line: 134, type: !215, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!215 = !DISubroutineType(types: !216)
!216 = !{!5, !5}
!217 = !DILocalVariable(name: "arg", arg: 1, scope: !214, file: !20, line: 134, type: !5)
!218 = !DILocation(line: 134, column: 14, scope: !214)
!219 = !DILocalVariable(name: "tid", scope: !214, file: !20, line: 136, type: !6)
!220 = !DILocation(line: 136, column: 15, scope: !214)
!221 = !DILocation(line: 136, column: 44, scope: !214)
!222 = !DILocation(line: 136, column: 32, scope: !214)
!223 = !DILocation(line: 136, column: 21, scope: !214)
!224 = !DILocation(line: 137, column: 20, scope: !214)
!225 = !DILocation(line: 137, column: 5, scope: !214)
!226 = !DILocation(line: 138, column: 15, scope: !214)
!227 = !DILocation(line: 138, column: 5, scope: !214)
!228 = !DILocation(line: 139, column: 20, scope: !214)
!229 = !DILocation(line: 139, column: 5, scope: !214)
!230 = !DILocation(line: 140, column: 5, scope: !214)
!231 = distinct !DISubprogram(name: "reader", scope: !20, file: !20, line: 144, type: !215, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!232 = !DILocalVariable(name: "arg", arg: 1, scope: !231, file: !20, line: 144, type: !5)
!233 = !DILocation(line: 144, column: 14, scope: !231)
!234 = !DILocalVariable(name: "tid", scope: !231, file: !20, line: 146, type: !6)
!235 = !DILocation(line: 146, column: 15, scope: !231)
!236 = !DILocation(line: 146, column: 44, scope: !231)
!237 = !DILocation(line: 146, column: 32, scope: !231)
!238 = !DILocation(line: 146, column: 21, scope: !231)
!239 = !DILocation(line: 147, column: 20, scope: !231)
!240 = !DILocation(line: 147, column: 5, scope: !231)
!241 = !DILocation(line: 148, column: 15, scope: !231)
!242 = !DILocation(line: 148, column: 5, scope: !231)
!243 = !DILocation(line: 149, column: 20, scope: !231)
!244 = !DILocation(line: 149, column: 5, scope: !231)
!245 = !DILocation(line: 151, column: 5, scope: !231)
!246 = distinct !DISubprogram(name: "semaphore_init", scope: !58, file: !58, line: 40, type: !247, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249, !6}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!250 = !DILocalVariable(name: "s", arg: 1, scope: !246, file: !58, line: 40, type: !249)
!251 = !DILocation(line: 40, column: 29, scope: !246)
!252 = !DILocalVariable(name: "n", arg: 2, scope: !246, file: !58, line: 40, type: !6)
!253 = !DILocation(line: 40, column: 42, scope: !246)
!254 = !DILocation(line: 42, column: 22, scope: !246)
!255 = !DILocation(line: 42, column: 25, scope: !246)
!256 = !DILocation(line: 42, column: 28, scope: !246)
!257 = !DILocation(line: 42, column: 5, scope: !246)
!258 = !DILocation(line: 43, column: 1, scope: !246)
!259 = distinct !DISubprogram(name: "writer_acquire", scope: !56, file: !56, line: 30, type: !84, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!260 = !DILocalVariable(name: "tid", arg: 1, scope: !259, file: !56, line: 30, type: !6)
!261 = !DILocation(line: 30, column: 26, scope: !259)
!262 = !DILocation(line: 32, column: 5, scope: !259)
!263 = !DILocation(line: 32, column: 5, scope: !264)
!264 = distinct !DILexicalBlock(scope: !259, file: !56, line: 32, column: 5)
!265 = !DILocation(line: 32, column: 5, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !56, line: 32, column: 5)
!267 = !DILocation(line: 32, column: 5, scope: !268)
!268 = distinct !DILexicalBlock(scope: !266, file: !56, line: 32, column: 5)
!269 = !DILocation(line: 33, column: 5, scope: !259)
!270 = !DILocation(line: 34, column: 1, scope: !259)
!271 = distinct !DISubprogram(name: "semaphore_acquire", scope: !58, file: !58, line: 55, type: !247, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!272 = !DILocalVariable(name: "s", arg: 1, scope: !271, file: !58, line: 55, type: !249)
!273 = !DILocation(line: 55, column: 32, scope: !271)
!274 = !DILocalVariable(name: "i", arg: 2, scope: !271, file: !58, line: 55, type: !6)
!275 = !DILocation(line: 55, column: 45, scope: !271)
!276 = !DILocation(line: 60, column: 33, scope: !271)
!277 = !DILocation(line: 60, column: 36, scope: !271)
!278 = !DILocation(line: 60, column: 39, scope: !271)
!279 = !DILocation(line: 60, column: 42, scope: !271)
!280 = !DILocation(line: 60, column: 5, scope: !271)
!281 = !DILocation(line: 61, column: 1, scope: !271)
!282 = distinct !DISubprogram(name: "writer_release", scope: !56, file: !56, line: 37, type: !84, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!283 = !DILocalVariable(name: "tid", arg: 1, scope: !282, file: !56, line: 37, type: !6)
!284 = !DILocation(line: 37, column: 26, scope: !282)
!285 = !DILocation(line: 39, column: 5, scope: !282)
!286 = !DILocation(line: 39, column: 5, scope: !287)
!287 = distinct !DILexicalBlock(scope: !282, file: !56, line: 39, column: 5)
!288 = !DILocation(line: 39, column: 5, scope: !289)
!289 = distinct !DILexicalBlock(scope: !287, file: !56, line: 39, column: 5)
!290 = !DILocation(line: 39, column: 5, scope: !291)
!291 = distinct !DILexicalBlock(scope: !289, file: !56, line: 39, column: 5)
!292 = !DILocation(line: 40, column: 5, scope: !282)
!293 = !DILocation(line: 41, column: 1, scope: !282)
!294 = distinct !DISubprogram(name: "semaphore_release", scope: !58, file: !58, line: 88, type: !247, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!295 = !DILocalVariable(name: "s", arg: 1, scope: !294, file: !58, line: 88, type: !249)
!296 = !DILocation(line: 88, column: 32, scope: !294)
!297 = !DILocalVariable(name: "i", arg: 2, scope: !294, file: !58, line: 88, type: !6)
!298 = !DILocation(line: 88, column: 45, scope: !294)
!299 = !DILocation(line: 90, column: 24, scope: !294)
!300 = !DILocation(line: 90, column: 27, scope: !294)
!301 = !DILocation(line: 90, column: 30, scope: !294)
!302 = !DILocation(line: 90, column: 5, scope: !294)
!303 = !DILocation(line: 91, column: 1, scope: !294)
!304 = distinct !DISubprogram(name: "reader_acquire", scope: !56, file: !56, line: 43, type: !84, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!305 = !DILocalVariable(name: "tid", arg: 1, scope: !304, file: !56, line: 43, type: !6)
!306 = !DILocation(line: 43, column: 26, scope: !304)
!307 = !DILocation(line: 45, column: 5, scope: !304)
!308 = !DILocation(line: 45, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !304, file: !56, line: 45, column: 5)
!310 = !DILocation(line: 45, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !309, file: !56, line: 45, column: 5)
!312 = !DILocation(line: 45, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !311, file: !56, line: 45, column: 5)
!314 = !DILocation(line: 46, column: 5, scope: !304)
!315 = !DILocation(line: 47, column: 1, scope: !304)
!316 = distinct !DISubprogram(name: "reader_release", scope: !56, file: !56, line: 50, type: !84, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !86)
!317 = !DILocalVariable(name: "tid", arg: 1, scope: !316, file: !56, line: 50, type: !6)
!318 = !DILocation(line: 50, column: 26, scope: !316)
!319 = !DILocation(line: 52, column: 5, scope: !316)
!320 = !DILocation(line: 52, column: 5, scope: !321)
!321 = distinct !DILexicalBlock(scope: !316, file: !56, line: 52, column: 5)
!322 = !DILocation(line: 52, column: 5, scope: !323)
!323 = distinct !DILexicalBlock(scope: !321, file: !56, line: 52, column: 5)
!324 = !DILocation(line: 52, column: 5, scope: !325)
!325 = distinct !DILexicalBlock(scope: !323, file: !56, line: 52, column: 5)
!326 = !DILocation(line: 53, column: 5, scope: !316)
!327 = !DILocation(line: 54, column: 1, scope: !316)
!328 = distinct !DISubprogram(name: "vatomic32_write", scope: !329, file: !329, line: 433, type: !330, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!329 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!330 = !DISubroutineType(types: !331)
!331 = !{null, !332, !6}
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!333 = !DILocalVariable(name: "a", arg: 1, scope: !328, file: !329, line: 433, type: !332)
!334 = !DILocation(line: 433, column: 30, scope: !328)
!335 = !DILocalVariable(name: "v", arg: 2, scope: !328, file: !329, line: 433, type: !6)
!336 = !DILocation(line: 433, column: 43, scope: !328)
!337 = !DILocation(line: 435, column: 5, scope: !328)
!338 = !{i64 2147942777}
!339 = !DILocation(line: 436, column: 23, scope: !328)
!340 = !DILocation(line: 436, column: 26, scope: !328)
!341 = !DILocation(line: 436, column: 30, scope: !328)
!342 = !DILocation(line: 436, column: 5, scope: !328)
!343 = !DILocation(line: 437, column: 5, scope: !328)
!344 = !{i64 2147942823}
!345 = !DILocation(line: 438, column: 1, scope: !328)
!346 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !347, file: !347, line: 5629, type: !348, scopeLine: 5630, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!347 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!348 = !DISubroutineType(types: !349)
!349 = !{!6, !332, !6, !6}
!350 = !DILocalVariable(name: "a", arg: 1, scope: !346, file: !347, line: 5629, type: !332)
!351 = !DILocation(line: 5629, column: 41, scope: !346)
!352 = !DILocalVariable(name: "c", arg: 2, scope: !346, file: !347, line: 5629, type: !6)
!353 = !DILocation(line: 5629, column: 54, scope: !346)
!354 = !DILocalVariable(name: "v", arg: 3, scope: !346, file: !347, line: 5629, type: !6)
!355 = !DILocation(line: 5629, column: 67, scope: !346)
!356 = !DILocalVariable(name: "cur", scope: !346, file: !347, line: 5631, type: !6)
!357 = !DILocation(line: 5631, column: 15, scope: !346)
!358 = !DILocalVariable(name: "old", scope: !346, file: !347, line: 5632, type: !6)
!359 = !DILocation(line: 5632, column: 15, scope: !346)
!360 = !DILocation(line: 5632, column: 40, scope: !346)
!361 = !DILocation(line: 5632, column: 21, scope: !346)
!362 = !DILocation(line: 5633, column: 5, scope: !346)
!363 = !DILocation(line: 5634, column: 15, scope: !364)
!364 = distinct !DILexicalBlock(scope: !346, file: !347, line: 5633, column: 8)
!365 = !DILocation(line: 5634, column: 13, scope: !364)
!366 = !DILocation(line: 5635, column: 9, scope: !364)
!367 = !DILocation(line: 5635, column: 18, scope: !364)
!368 = !DILocation(line: 5635, column: 25, scope: !364)
!369 = !DILocation(line: 5635, column: 22, scope: !364)
!370 = !DILocation(line: 5635, column: 16, scope: !364)
!371 = !DILocation(line: 5636, column: 43, scope: !372)
!372 = distinct !DILexicalBlock(scope: !364, file: !347, line: 5635, column: 29)
!373 = !DILocation(line: 5636, column: 46, scope: !372)
!374 = !DILocation(line: 5636, column: 19, scope: !372)
!375 = !DILocation(line: 5636, column: 17, scope: !372)
!376 = distinct !{!376, !366, !377, !161}
!377 = !DILocation(line: 5637, column: 9, scope: !364)
!378 = !DILocation(line: 5638, column: 5, scope: !364)
!379 = !DILocation(line: 5638, column: 43, scope: !346)
!380 = !DILocation(line: 5638, column: 46, scope: !346)
!381 = !DILocation(line: 5638, column: 51, scope: !346)
!382 = !DILocation(line: 5638, column: 57, scope: !346)
!383 = !DILocation(line: 5638, column: 55, scope: !346)
!384 = !DILocation(line: 5638, column: 21, scope: !346)
!385 = !DILocation(line: 5638, column: 19, scope: !346)
!386 = !DILocation(line: 5638, column: 64, scope: !346)
!387 = !DILocation(line: 5638, column: 61, scope: !346)
!388 = distinct !{!388, !362, !389, !161}
!389 = !DILocation(line: 5638, column: 67, scope: !346)
!390 = !DILocation(line: 5639, column: 12, scope: !346)
!391 = !DILocation(line: 5639, column: 5, scope: !346)
!392 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !329, file: !329, line: 201, type: !393, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!393 = !DISubroutineType(types: !394)
!394 = !{!6, !332}
!395 = !DILocalVariable(name: "a", arg: 1, scope: !392, file: !329, line: 201, type: !332)
!396 = !DILocation(line: 201, column: 33, scope: !392)
!397 = !DILocation(line: 203, column: 5, scope: !392)
!398 = !{i64 2147941433}
!399 = !DILocalVariable(name: "tmp", scope: !392, file: !329, line: 204, type: !6)
!400 = !DILocation(line: 204, column: 15, scope: !392)
!401 = !DILocation(line: 205, column: 10, scope: !392)
!402 = !DILocation(line: 205, column: 13, scope: !392)
!403 = !DILocation(line: 204, column: 32, scope: !392)
!404 = !DILocation(line: 206, column: 5, scope: !392)
!405 = !{i64 2147941479}
!406 = !DILocation(line: 207, column: 12, scope: !392)
!407 = !DILocation(line: 207, column: 5, scope: !392)
!408 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !347, file: !347, line: 4268, type: !409, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!409 = !DISubroutineType(types: !410)
!410 = !{!6, !332, !6}
!411 = !DILocalVariable(name: "a", arg: 1, scope: !408, file: !347, line: 4268, type: !332)
!412 = !DILocation(line: 4268, column: 38, scope: !408)
!413 = !DILocalVariable(name: "c", arg: 2, scope: !408, file: !347, line: 4268, type: !6)
!414 = !DILocation(line: 4268, column: 51, scope: !408)
!415 = !DILocalVariable(name: "cur", scope: !408, file: !347, line: 4270, type: !6)
!416 = !DILocation(line: 4270, column: 15, scope: !408)
!417 = !DILocation(line: 4271, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !408, file: !347, line: 4271, column: 5)
!419 = !DILocation(line: 4271, column: 5, scope: !420)
!420 = distinct !DILexicalBlock(scope: !418, file: !347, line: 4271, column: 5)
!421 = !DILocation(line: 4272, column: 9, scope: !422)
!422 = distinct !DILexicalBlock(scope: !420, file: !347, line: 4271, column: 59)
!423 = !DILocation(line: 4272, column: 9, scope: !424)
!424 = distinct !DILexicalBlock(scope: !422, file: !347, line: 4272, column: 9)
!425 = !DILocation(line: 4273, column: 5, scope: !422)
!426 = distinct !{!426, !417, !427, !161}
!427 = !DILocation(line: 4273, column: 5, scope: !418)
!428 = !DILocation(line: 4274, column: 12, scope: !408)
!429 = !DILocation(line: 4274, column: 5, scope: !408)
!430 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !329, file: !329, line: 1110, type: !348, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!431 = !DILocalVariable(name: "a", arg: 1, scope: !430, file: !329, line: 1110, type: !332)
!432 = !DILocation(line: 1110, column: 36, scope: !430)
!433 = !DILocalVariable(name: "e", arg: 2, scope: !430, file: !329, line: 1110, type: !6)
!434 = !DILocation(line: 1110, column: 49, scope: !430)
!435 = !DILocalVariable(name: "v", arg: 3, scope: !430, file: !329, line: 1110, type: !6)
!436 = !DILocation(line: 1110, column: 62, scope: !430)
!437 = !DILocalVariable(name: "exp", scope: !430, file: !329, line: 1112, type: !6)
!438 = !DILocation(line: 1112, column: 15, scope: !430)
!439 = !DILocation(line: 1112, column: 32, scope: !430)
!440 = !DILocation(line: 1113, column: 5, scope: !430)
!441 = !{i64 2147946629}
!442 = !DILocation(line: 1114, column: 34, scope: !430)
!443 = !DILocation(line: 1114, column: 37, scope: !430)
!444 = !DILocation(line: 1114, column: 58, scope: !430)
!445 = !DILocation(line: 1114, column: 5, scope: !430)
!446 = !DILocation(line: 1117, column: 5, scope: !430)
!447 = !{i64 2147946683}
!448 = !DILocation(line: 1118, column: 12, scope: !430)
!449 = !DILocation(line: 1118, column: 5, scope: !430)
!450 = distinct !DISubprogram(name: "verification_loop_begin", scope: !208, file: !208, line: 28, type: !78, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!451 = !DILocation(line: 31, column: 1, scope: !450)
!452 = distinct !DISubprogram(name: "verification_spin_start", scope: !208, file: !208, line: 33, type: !78, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!453 = !DILocation(line: 36, column: 1, scope: !452)
!454 = distinct !DISubprogram(name: "verification_spin_end", scope: !208, file: !208, line: 38, type: !455, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!455 = !DISubroutineType(types: !456)
!456 = !{null, !132}
!457 = !DILocalVariable(name: "v", arg: 1, scope: !454, file: !208, line: 38, type: !132)
!458 = !DILocation(line: 38, column: 27, scope: !454)
!459 = !DILocation(line: 41, column: 1, scope: !454)
!460 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !347, file: !347, line: 2304, type: !330, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!461 = !DILocalVariable(name: "a", arg: 1, scope: !460, file: !347, line: 2304, type: !332)
!462 = !DILocation(line: 2304, column: 32, scope: !460)
!463 = !DILocalVariable(name: "v", arg: 2, scope: !460, file: !347, line: 2304, type: !6)
!464 = !DILocation(line: 2304, column: 45, scope: !460)
!465 = !DILocation(line: 2306, column: 33, scope: !460)
!466 = !DILocation(line: 2306, column: 36, scope: !460)
!467 = !DILocation(line: 2306, column: 11, scope: !460)
!468 = !DILocation(line: 2307, column: 1, scope: !460)
!469 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !329, file: !329, line: 2431, type: !409, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !86)
!470 = !DILocalVariable(name: "a", arg: 1, scope: !469, file: !329, line: 2431, type: !332)
!471 = !DILocation(line: 2431, column: 36, scope: !469)
!472 = !DILocalVariable(name: "v", arg: 2, scope: !469, file: !329, line: 2431, type: !6)
!473 = !DILocation(line: 2431, column: 49, scope: !469)
!474 = !DILocation(line: 2433, column: 5, scope: !469)
!475 = !{i64 2147953889}
!476 = !DILocalVariable(name: "tmp", scope: !469, file: !329, line: 2434, type: !6)
!477 = !DILocation(line: 2434, column: 15, scope: !469)
!478 = !DILocation(line: 2435, column: 10, scope: !469)
!479 = !DILocation(line: 2435, column: 13, scope: !469)
!480 = !DILocation(line: 2435, column: 17, scope: !469)
!481 = !DILocation(line: 2434, column: 32, scope: !469)
!482 = !DILocation(line: 2436, column: 5, scope: !469)
!483 = !{i64 2147953935}
!484 = !DILocation(line: 2437, column: 12, scope: !469)
!485 = !DILocation(line: 2437, column: 5, scope: !469)
