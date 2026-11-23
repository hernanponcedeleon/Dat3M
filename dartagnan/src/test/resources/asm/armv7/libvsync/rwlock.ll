; ModuleID = '/opt/libvsync/test/spinlock/rwlock.c'
source_filename = "/opt/libvsync/test/spinlock/rwlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rwlock_s = type { i32, %struct.vatomic32_s, %struct.semaphore_s }
%struct.vatomic32_s = type { i32 }
%struct.semaphore_s = type { %struct.vatomic32_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !73
@.str = private unnamed_addr constant [25 x i8] c"g_cs_x and g_cs_y differ\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [32 x i8] c"a && \22g_cs_x and g_cs_y differ\22\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [60 x i8] c"/opt/libvsync/test/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !29
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !34
@.str.3 = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.4 = private unnamed_addr constant [12 x i8] c"g_cs_x == 2\00", align 1, !dbg !48
@lock = dso_local global %struct.rwlock_s { i32 1073741824, %struct.vatomic32_s zeroinitializer, %struct.semaphore_s { %struct.vatomic32_s { i32 1073741824 } } }, align 4, !dbg !53

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !83 {
  ret void, !dbg !86
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !87 {
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !89 {
  ret void, !dbg !90
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !91 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !95, !DIExpression(), !96)
  br label %3, !dbg !97

3:                                                ; preds = %1
  br label %4, !dbg !98

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !100
  br label %6, !dbg !100

6:                                                ; preds = %4
  br label %7, !dbg !102

7:                                                ; preds = %6
  br label %8, !dbg !100

8:                                                ; preds = %7
  br label %9, !dbg !98

9:                                                ; preds = %8
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !104
  %11 = add i32 %10, 1, !dbg !104
  store i32 %11, ptr @g_cs_x, align 4, !dbg !104
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !105
  %13 = add i32 %12, 1, !dbg !105
  store i32 %13, ptr @g_cs_y, align 4, !dbg !105
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !107 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !108, !DIExpression(), !109)
  br label %4, !dbg !110

4:                                                ; preds = %1
  br label %5, !dbg !111

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !113
  br label %7, !dbg !113

7:                                                ; preds = %5
  br label %8, !dbg !115

8:                                                ; preds = %7
  br label %9, !dbg !113

9:                                                ; preds = %8
  br label %10, !dbg !111

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !117, !DIExpression(), !118)
  %11 = load i32, ptr @g_cs_x, align 4, !dbg !119
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !120
  %13 = icmp eq i32 %11, %12, !dbg !121
  %14 = zext i1 %13 to i32, !dbg !121
  store i32 %14, ptr %3, align 4, !dbg !118
  %15 = load i32, ptr %3, align 4, !dbg !122
  %16 = icmp ne i32 %15, 0, !dbg !122
  br i1 %16, label %17, label %19, !dbg !122

17:                                               ; preds = %10
  br i1 true, label %18, label %19, !dbg !125

18:                                               ; preds = %17
  br label %20, !dbg !125

19:                                               ; preds = %17, %10
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !122
  unreachable, !dbg !122

20:                                               ; preds = %18
  ret void, !dbg !126
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !127 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !128
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !128
  %3 = icmp eq i32 %1, %2, !dbg !128
  br i1 %3, label %4, label %5, !dbg !131

4:                                                ; preds = %0
  br label %6, !dbg !131

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 135, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !128
  unreachable, !dbg !128

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !132
  %8 = icmp eq i32 %7, 2, !dbg !132
  br i1 %8, label %9, label %10, !dbg !135

9:                                                ; preds = %6
  br label %11, !dbg !135

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 136, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !132
  unreachable, !dbg !132

11:                                               ; preds = %9
  ret void, !dbg !136
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !137 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !141, !DIExpression(), !148)
  call void @init(), !dbg !149
    #dbg_declare(ptr %3, !150, !DIExpression(), !152)
  store i32 0, ptr %3, align 4, !dbg !152
  br label %6, !dbg !153

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !154
  %8 = icmp ult i32 %7, 2, !dbg !156
  br i1 %8, label %9, label %18, !dbg !157

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !158
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !160
  %12 = load i32, ptr %3, align 4, !dbg !161
  %13 = inttoptr i32 %12 to ptr, !dbg !162
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !163
  br label %15, !dbg !164

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !165
  %17 = add i32 %16, 1, !dbg !165
  store i32 %17, ptr %3, align 4, !dbg !165
  br label %6, !dbg !166, !llvm.loop !167

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !170, !DIExpression(), !172)
  store i32 2, ptr %4, align 4, !dbg !172
  br label %19, !dbg !173

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !174
  %21 = icmp ult i32 %20, 3, !dbg !176
  br i1 %21, label %22, label %31, !dbg !177

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !178
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !180
  %25 = load i32, ptr %4, align 4, !dbg !181
  %26 = inttoptr i32 %25 to ptr, !dbg !182
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !183
  br label %28, !dbg !184

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !185
  %30 = add i32 %29, 1, !dbg !185
  store i32 %30, ptr %4, align 4, !dbg !185
  br label %19, !dbg !186, !llvm.loop !187

31:                                               ; preds = %19
  call void @post(), !dbg !189
    #dbg_declare(ptr %5, !190, !DIExpression(), !192)
  store i32 0, ptr %5, align 4, !dbg !192
  br label %32, !dbg !193

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !194
  %34 = icmp ult i32 %33, 3, !dbg !196
  br i1 %34, label %35, label %43, !dbg !197

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !198
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !200
  %38 = load i32, ptr %37, align 4, !dbg !200
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !201
  br label %40, !dbg !202

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !203
  %42 = add i32 %41, 1, !dbg !203
  store i32 %42, ptr %5, align 4, !dbg !203
  br label %32, !dbg !204, !llvm.loop !205

43:                                               ; preds = %32
  call void @check(), !dbg !207
  call void @fini(), !dbg !208
  ret i32 0, !dbg !209
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !210 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !213, !DIExpression(), !214)
    #dbg_declare(ptr %3, !215, !DIExpression(), !216)
  %4 = load ptr, ptr %2, align 4, !dbg !217
  %5 = ptrtoint ptr %4 to i32, !dbg !218
  store i32 %5, ptr %3, align 4, !dbg !216
  %6 = load i32, ptr %3, align 4, !dbg !219
  call void @writer_acquire(i32 noundef %6), !dbg !220
  %7 = load i32, ptr %3, align 4, !dbg !221
  call void @writer_cs(i32 noundef %7), !dbg !222
  %8 = load i32, ptr %3, align 4, !dbg !223
  call void @writer_release(i32 noundef %8), !dbg !224
  ret ptr null, !dbg !225
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !226 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !227, !DIExpression(), !228)
    #dbg_declare(ptr %3, !229, !DIExpression(), !230)
  %4 = load ptr, ptr %2, align 4, !dbg !231
  %5 = ptrtoint ptr %4 to i32, !dbg !232
  store i32 %5, ptr %3, align 4, !dbg !230
  %6 = load i32, ptr %3, align 4, !dbg !233
  call void @reader_acquire(i32 noundef %6), !dbg !234
  %7 = load i32, ptr %3, align 4, !dbg !235
  call void @reader_cs(i32 noundef %7), !dbg !236
  %8 = load i32, ptr %3, align 4, !dbg !237
  call void @reader_release(i32 noundef %8), !dbg !238
  ret ptr null, !dbg !239
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !240 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !241, !DIExpression(), !242)
  br label %3, !dbg !243

3:                                                ; preds = %1
  br label %4, !dbg !244

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !246
  br label %6, !dbg !246

6:                                                ; preds = %4
  br label %7, !dbg !248

7:                                                ; preds = %6
  br label %8, !dbg !246

8:                                                ; preds = %7
  br label %9, !dbg !244

9:                                                ; preds = %8
  call void @rwlock_write_acquire(ptr noundef @lock), !dbg !250
  ret void, !dbg !251
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_write_acquire(ptr noundef %0) #0 !dbg !252 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !256, !DIExpression(), !257)
  %3 = load ptr, ptr %2, align 4, !dbg !258
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !259
  %5 = call i32 @vatomic32_await_eq_set_rlx(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !260
  %6 = load ptr, ptr %2, align 4, !dbg !261
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !262
  %8 = load ptr, ptr %2, align 4, !dbg !263
  %9 = getelementptr inbounds %struct.rwlock_s, ptr %8, i32 0, i32 0, !dbg !264
  %10 = load i32, ptr %9, align 4, !dbg !264
  call void @semaphore_acquire(ptr noundef %7, i32 noundef %10), !dbg !265
  ret void, !dbg !266
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !267 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  br label %3, !dbg !270

3:                                                ; preds = %1
  br label %4, !dbg !271

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !273
  br label %6, !dbg !273

6:                                                ; preds = %4
  br label %7, !dbg !275

7:                                                ; preds = %6
  br label %8, !dbg !273

8:                                                ; preds = %7
  br label %9, !dbg !271

9:                                                ; preds = %8
  call void @rwlock_write_release(ptr noundef @lock), !dbg !277
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_write_release(ptr noundef %0) #0 !dbg !279 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !280, !DIExpression(), !281)
  %3 = load ptr, ptr %2, align 4, !dbg !282
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !283
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !284
  %5 = load ptr, ptr %2, align 4, !dbg !285
  %6 = getelementptr inbounds %struct.rwlock_s, ptr %5, i32 0, i32 2, !dbg !286
  %7 = load ptr, ptr %2, align 4, !dbg !287
  %8 = getelementptr inbounds %struct.rwlock_s, ptr %7, i32 0, i32 0, !dbg !288
  %9 = load i32, ptr %8, align 4, !dbg !288
  call void @semaphore_release(ptr noundef %6, i32 noundef %9), !dbg !289
  ret void, !dbg !290
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !291 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
  br label %3, !dbg !294

3:                                                ; preds = %1
  br label %4, !dbg !295

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !297
  br label %6, !dbg !297

6:                                                ; preds = %4
  br label %7, !dbg !299

7:                                                ; preds = %6
  br label %8, !dbg !297

8:                                                ; preds = %7
  br label %9, !dbg !295

9:                                                ; preds = %8
  call void @rwlock_read_acquire(ptr noundef @lock), !dbg !301
  ret void, !dbg !302
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_read_acquire(ptr noundef %0) #0 !dbg !303 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !304, !DIExpression(), !305)
  %3 = load ptr, ptr %2, align 4, !dbg !306
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !307
  %5 = call i32 @vatomic32_await_eq_rlx(ptr noundef %4, i32 noundef 0), !dbg !308
  %6 = load ptr, ptr %2, align 4, !dbg !309
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !310
  call void @semaphore_acquire(ptr noundef %7, i32 noundef 1), !dbg !311
  ret void, !dbg !312
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !313 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !314, !DIExpression(), !315)
  br label %3, !dbg !316

3:                                                ; preds = %1
  br label %4, !dbg !317

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !319
  br label %6, !dbg !319

6:                                                ; preds = %4
  br label %7, !dbg !321

7:                                                ; preds = %6
  br label %8, !dbg !319

8:                                                ; preds = %7
  br label %9, !dbg !317

9:                                                ; preds = %8
  call void @rwlock_read_release(ptr noundef @lock), !dbg !323
  ret void, !dbg !324
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_read_release(ptr noundef %0) #0 !dbg !325 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !326, !DIExpression(), !327)
  %3 = load ptr, ptr %2, align 4, !dbg !328
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 2, !dbg !329
  call void @semaphore_release(ptr noundef %4, i32 noundef 1), !dbg !330
  ret void, !dbg !331
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_set_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !332 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !337, !DIExpression(), !338)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !339, !DIExpression(), !340)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !341, !DIExpression(), !342)
  br label %7, !dbg !343

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 4, !dbg !344
  %9 = load i32, ptr %5, align 4, !dbg !346
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !347
  br label %11, !dbg !348

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 4, !dbg !349
  %13 = load i32, ptr %5, align 4, !dbg !350
  %14 = load i32, ptr %6, align 4, !dbg !351
  %15 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !352
  %16 = load i32, ptr %5, align 4, !dbg !353
  %17 = icmp ne i32 %15, %16, !dbg !354
  br i1 %17, label %7, label %18, !dbg !348, !llvm.loop !355

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !357
  ret i32 %19, !dbg !358
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !359 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !363, !DIExpression(), !364)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !365, !DIExpression(), !366)
  %5 = load ptr, ptr %3, align 4, !dbg !367
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !368
  %7 = load i32, ptr %4, align 4, !dbg !369
  %8 = load i32, ptr %4, align 4, !dbg !370
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !371
  ret void, !dbg !372
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !373 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !378, !DIExpression(), !379)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !380, !DIExpression(), !381)
    #dbg_declare(ptr %5, !382, !DIExpression(), !383)
  %8 = load i32, ptr %4, align 4, !dbg !384
  store i32 %8, ptr %5, align 4, !dbg !383
    #dbg_declare(ptr %6, !385, !DIExpression(), !386)
  store i32 0, ptr %6, align 4, !dbg !386
    #dbg_declare(ptr %7, !387, !DIExpression(), !389)
  store i32 0, ptr %7, align 4, !dbg !389
  br label %9, !dbg !389

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !390
  %11 = call i32 @vatomic32_read_rlx(ptr noundef %10), !dbg !390
  store i32 %11, ptr %6, align 4, !dbg !390
  %12 = load i32, ptr %4, align 4, !dbg !390
  %13 = icmp ne i32 %11, %12, !dbg !390
  %14 = zext i1 %13 to i32, !dbg !390
  store i32 %14, ptr %7, align 4, !dbg !390
  %15 = load i32, ptr %7, align 4, !dbg !390
  %16 = icmp ne i32 %15, 0, !dbg !389
  br i1 %16, label %17, label %21, !dbg !389

17:                                               ; preds = %9
  br label %18, !dbg !392

18:                                               ; preds = %17
  br label %19, !dbg !394

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !396
  store i32 %20, ptr %5, align 4, !dbg !397
  br label %9, !dbg !390, !llvm.loop !398

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !400
  ret i32 %22, !dbg !401
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !402 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !404, !DIExpression(), !405)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !406, !DIExpression(), !407)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !408, !DIExpression(), !409)
    #dbg_declare(ptr %7, !410, !DIExpression(), !411)
  %10 = load i32, ptr %5, align 4, !dbg !412
  store i32 %10, ptr %7, align 4, !dbg !411
  call void asm sideeffect "", "~{memory}"() #5, !dbg !413, !srcloc !414
  %11 = load ptr, ptr %4, align 4, !dbg !415
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !416
  %13 = load i32, ptr %6, align 4, !dbg !417
  store i32 %13, ptr %8, align 4, !dbg !418
  %14 = load i32, ptr %7, align 4, !dbg !418
  %15 = load i32, ptr %8, align 4, !dbg !418
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !418
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !418
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !418
  br i1 %18, label %20, label %19, !dbg !418

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !418
  br label %20, !dbg !418

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !418
  store i8 %21, ptr %9, align 1, !dbg !418
  %22 = load i8, ptr %9, align 1, !dbg !418
  %23 = trunc i8 %22 to i1, !dbg !418
  call void asm sideeffect "", "~{memory}"() #5, !dbg !419, !srcloc !420
  %24 = load i32, ptr %7, align 4, !dbg !421
  ret i32 %24, !dbg !422
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !423 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !426, !DIExpression(), !427)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !428, !srcloc !429
    #dbg_declare(ptr %3, !430, !DIExpression(), !431)
  %5 = load ptr, ptr %2, align 4, !dbg !432
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !433
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !434
  store i32 %7, ptr %4, align 4, !dbg !434
  %8 = load i32, ptr %4, align 4, !dbg !434
  store i32 %8, ptr %3, align 4, !dbg !431
  call void asm sideeffect "", "~{memory}"() #5, !dbg !435, !srcloc !436
  %9 = load i32, ptr %3, align 4, !dbg !437
  ret i32 %9, !dbg !438
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !439 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !440, !DIExpression(), !441)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !442, !DIExpression(), !443)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !444, !DIExpression(), !445)
    #dbg_declare(ptr %7, !446, !DIExpression(), !447)
  store i32 0, ptr %7, align 4, !dbg !447
    #dbg_declare(ptr %8, !448, !DIExpression(), !449)
  %9 = load ptr, ptr %4, align 4, !dbg !450
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !451
  store i32 %10, ptr %8, align 4, !dbg !449
  br label %11, !dbg !452

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !453
  store i32 %12, ptr %7, align 4, !dbg !455
  br label %13, !dbg !456

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !457
  %15 = load i32, ptr %5, align 4, !dbg !458
  %16 = icmp uge i32 %14, %15, !dbg !459
  %17 = xor i1 %16, true, !dbg !460
  br i1 %17, label %18, label %22, !dbg !456

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 4, !dbg !461
  %20 = load i32, ptr %7, align 4, !dbg !463
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !464
  store i32 %21, ptr %7, align 4, !dbg !465
  br label %13, !dbg !456, !llvm.loop !466

22:                                               ; preds = %13
  br label %23, !dbg !468

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 4, !dbg !469
  %25 = load i32, ptr %7, align 4, !dbg !470
  %26 = load i32, ptr %7, align 4, !dbg !471
  %27 = load i32, ptr %6, align 4, !dbg !472
  %28 = sub i32 %26, %27, !dbg !473
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !474
  store i32 %29, ptr %8, align 4, !dbg !475
  %30 = load i32, ptr %7, align 4, !dbg !476
  %31 = icmp ne i32 %29, %30, !dbg !477
  br i1 %31, label %11, label %32, !dbg !468, !llvm.loop !478

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !480
  ret i32 %33, !dbg !481
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !482 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !483, !DIExpression(), !484)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !485, !DIExpression(), !486)
    #dbg_declare(ptr %5, !487, !DIExpression(), !488)
  store i32 0, ptr %5, align 4, !dbg !488
    #dbg_declare(ptr %6, !489, !DIExpression(), !491)
  store i32 0, ptr %6, align 4, !dbg !491
  br label %7, !dbg !491

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !492
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !492
  store i32 %9, ptr %5, align 4, !dbg !492
  %10 = load i32, ptr %5, align 4, !dbg !492
  %11 = load i32, ptr %4, align 4, !dbg !492
  %12 = icmp eq i32 %10, %11, !dbg !492
  %13 = zext i1 %12 to i32, !dbg !492
  store i32 %13, ptr %6, align 4, !dbg !492
  %14 = load i32, ptr %6, align 4, !dbg !492
  %15 = icmp ne i32 %14, 0, !dbg !491
  br i1 %15, label %16, label %19, !dbg !491

16:                                               ; preds = %7
  br label %17, !dbg !494

17:                                               ; preds = %16
  br label %18, !dbg !496

18:                                               ; preds = %17
  br label %7, !dbg !492, !llvm.loop !498

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !500
  ret i32 %20, !dbg !501
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !502 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !503, !DIExpression(), !504)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !505, !DIExpression(), !506)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !507, !DIExpression(), !508)
    #dbg_declare(ptr %7, !509, !DIExpression(), !510)
  %10 = load i32, ptr %5, align 4, !dbg !511
  store i32 %10, ptr %7, align 4, !dbg !510
  call void asm sideeffect "", "~{memory}"() #5, !dbg !512, !srcloc !513
  %11 = load ptr, ptr %4, align 4, !dbg !514
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !515
  %13 = load i32, ptr %6, align 4, !dbg !516
  store i32 %13, ptr %8, align 4, !dbg !517
  %14 = load i32, ptr %7, align 4, !dbg !517
  %15 = load i32, ptr %8, align 4, !dbg !517
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !517
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !517
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !517
  br i1 %18, label %20, label %19, !dbg !517

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !517
  br label %20, !dbg !517

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !517
  store i8 %21, ptr %9, align 1, !dbg !517
  %22 = load i8, ptr %9, align 1, !dbg !517
  %23 = trunc i8 %22 to i1, !dbg !517
  call void asm sideeffect "", "~{memory}"() #5, !dbg !518, !srcloc !519
  %24 = load i32, ptr %7, align 4, !dbg !520
  ret i32 %24, !dbg !521
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !522 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !525, !DIExpression(), !526)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !527, !DIExpression(), !528)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !529, !srcloc !530
  %6 = load ptr, ptr %3, align 4, !dbg !531
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !532
  %8 = load i32, ptr %4, align 4, !dbg !533
  store i32 %8, ptr %5, align 4, !dbg !534
  %9 = load i32, ptr %5, align 4, !dbg !534
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !534
  call void asm sideeffect "", "~{memory}"() #5, !dbg !535, !srcloc !536
  ret void, !dbg !537
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !538 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !539, !DIExpression(), !540)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !541, !DIExpression(), !542)
  %5 = load ptr, ptr %3, align 4, !dbg !543
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !544
  %7 = load i32, ptr %4, align 4, !dbg !545
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !546
  ret void, !dbg !547
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !548 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !549, !DIExpression(), !550)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !551, !DIExpression(), !552)
  %5 = load ptr, ptr %3, align 4, !dbg !553
  %6 = load i32, ptr %4, align 4, !dbg !554
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !555
  ret void, !dbg !556
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !557 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !560, !DIExpression(), !561)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !562, !DIExpression(), !563)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !564, !srcloc !565
    #dbg_declare(ptr %5, !566, !DIExpression(), !567)
  %8 = load ptr, ptr %3, align 4, !dbg !568
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !569
  %10 = load i32, ptr %4, align 4, !dbg !570
  store i32 %10, ptr %6, align 4, !dbg !571
  %11 = load i32, ptr %6, align 4, !dbg !571
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !571
  store i32 %12, ptr %7, align 4, !dbg !571
  %13 = load i32, ptr %7, align 4, !dbg !571
  store i32 %13, ptr %5, align 4, !dbg !567
  call void asm sideeffect "", "~{memory}"() #5, !dbg !572, !srcloc !573
  %14 = load i32, ptr %5, align 4, !dbg !574
  ret i32 %14, !dbg !575
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!75, !76, !77, !78, !79, !80, !81}
!llvm.ident = !{!82}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 115, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rwlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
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
!16 = !{!17, !24, !29, !34, !40, !45, !48, !53, !0, !73}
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
!54 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !55, line: 17, type: !56, isLocal: false, isDefinition: true)
!55 = !DIFile(filename: "libvsync/test/spinlock/rwlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !57, line: 55, baseType: !58)
!57 = !DIFile(filename: "libvsync/include/vsync/spinlock/rwlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "da7cc8a3fa44a15d7deb7caf7af85b14")
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rwlock_s", file: !57, line: 51, size: 96, elements: !59)
!59 = !{!60, !61, !67}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !58, file: !57, line: 52, baseType: !6, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "wb", scope: !58, file: !57, line: 53, baseType: !62, size: 32, align: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !63, line: 35, baseType: !64)
!63 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !63, line: 33, size: 32, align: 32, elements: !65)
!65 = !{!66}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !64, file: !63, line: 34, baseType: !6, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "rs", scope: !58, file: !57, line: 54, baseType: !68, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "semaphore_t", file: !69, line: 23, baseType: !70)
!69 = !DIFile(filename: "libvsync/include/vsync/spinlock/semaphore.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bacec207ec49ce6e19e7aeaabf30f612")
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "semaphore_s", file: !69, line: 21, size: 32, elements: !71)
!71 = !{!72}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !70, file: !69, line: 22, baseType: !62, size: 32, align: 32)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 116, type: !6, isLocal: true, isDefinition: true)
!75 = !{i32 7, !"Dwarf Version", i32 5}
!76 = !{i32 2, !"Debug Info Version", i32 3}
!77 = !{i32 1, !"wchar_size", i32 4}
!78 = !{i32 1, !"min_enum_size", i32 4}
!79 = !{i32 8, !"PIC Level", i32 2}
!80 = !{i32 7, !"PIE Level", i32 2}
!81 = !{i32 7, !"frame-pointer", i32 2}
!82 = !{!"Debian clang version 19.1.7 (3+b1)"}
!83 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 59, type: !84, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DISubroutineType(types: !85)
!85 = !{null}
!86 = !DILocation(line: 61, column: 1, scope: !83)
!87 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 68, type: !84, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!88 = !DILocation(line: 70, column: 1, scope: !87)
!89 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 77, type: !84, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 79, column: 1, scope: !89)
!91 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 119, type: !92, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!92 = !DISubroutineType(types: !93)
!93 = !{null, !6}
!94 = !{}
!95 = !DILocalVariable(name: "tid", arg: 1, scope: !91, file: !19, line: 119, type: !6)
!96 = !DILocation(line: 119, column: 21, scope: !91)
!97 = !DILocation(line: 121, column: 5, scope: !91)
!98 = !DILocation(line: 121, column: 5, scope: !99)
!99 = distinct !DILexicalBlock(scope: !91, file: !19, line: 121, column: 5)
!100 = !DILocation(line: 121, column: 5, scope: !101)
!101 = distinct !DILexicalBlock(scope: !99, file: !19, line: 121, column: 5)
!102 = !DILocation(line: 121, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !101, file: !19, line: 121, column: 5)
!104 = !DILocation(line: 122, column: 11, scope: !91)
!105 = !DILocation(line: 123, column: 11, scope: !91)
!106 = !DILocation(line: 124, column: 1, scope: !91)
!107 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 126, type: !92, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!108 = !DILocalVariable(name: "tid", arg: 1, scope: !107, file: !19, line: 126, type: !6)
!109 = !DILocation(line: 126, column: 21, scope: !107)
!110 = !DILocation(line: 128, column: 5, scope: !107)
!111 = !DILocation(line: 128, column: 5, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !19, line: 128, column: 5)
!113 = !DILocation(line: 128, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !112, file: !19, line: 128, column: 5)
!115 = !DILocation(line: 128, column: 5, scope: !116)
!116 = distinct !DILexicalBlock(scope: !114, file: !19, line: 128, column: 5)
!117 = !DILocalVariable(name: "a", scope: !107, file: !19, line: 129, type: !12)
!118 = !DILocation(line: 129, column: 14, scope: !107)
!119 = !DILocation(line: 129, column: 19, scope: !107)
!120 = !DILocation(line: 129, column: 29, scope: !107)
!121 = !DILocation(line: 129, column: 26, scope: !107)
!122 = !DILocation(line: 130, column: 5, scope: !123)
!123 = distinct !DILexicalBlock(scope: !124, file: !19, line: 130, column: 5)
!124 = distinct !DILexicalBlock(scope: !107, file: !19, line: 130, column: 5)
!125 = !DILocation(line: 130, column: 5, scope: !124)
!126 = !DILocation(line: 131, column: 1, scope: !107)
!127 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 133, type: !84, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!128 = !DILocation(line: 135, column: 5, scope: !129)
!129 = distinct !DILexicalBlock(scope: !130, file: !19, line: 135, column: 5)
!130 = distinct !DILexicalBlock(scope: !127, file: !19, line: 135, column: 5)
!131 = !DILocation(line: 135, column: 5, scope: !130)
!132 = !DILocation(line: 136, column: 5, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !19, line: 136, column: 5)
!134 = distinct !DILexicalBlock(scope: !127, file: !19, line: 136, column: 5)
!135 = !DILocation(line: 136, column: 5, scope: !134)
!136 = !DILocation(line: 137, column: 1, scope: !127)
!137 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 162, type: !138, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!138 = !DISubroutineType(types: !139)
!139 = !{!140}
!140 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!141 = !DILocalVariable(name: "t", scope: !137, file: !19, line: 164, type: !142)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !143, size: 96, elements: !146)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !144, line: 27, baseType: !145)
!144 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!145 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!146 = !{!147}
!147 = !DISubrange(count: 3)
!148 = !DILocation(line: 164, column: 15, scope: !137)
!149 = !DILocation(line: 171, column: 5, scope: !137)
!150 = !DILocalVariable(name: "i", scope: !151, file: !19, line: 173, type: !13)
!151 = distinct !DILexicalBlock(scope: !137, file: !19, line: 173, column: 5)
!152 = !DILocation(line: 173, column: 21, scope: !151)
!153 = !DILocation(line: 173, column: 10, scope: !151)
!154 = !DILocation(line: 173, column: 28, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !19, line: 173, column: 5)
!156 = !DILocation(line: 173, column: 30, scope: !155)
!157 = !DILocation(line: 173, column: 5, scope: !151)
!158 = !DILocation(line: 174, column: 33, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !19, line: 173, column: 47)
!160 = !DILocation(line: 174, column: 31, scope: !159)
!161 = !DILocation(line: 174, column: 56, scope: !159)
!162 = !DILocation(line: 174, column: 48, scope: !159)
!163 = !DILocation(line: 174, column: 15, scope: !159)
!164 = !DILocation(line: 175, column: 5, scope: !159)
!165 = !DILocation(line: 173, column: 43, scope: !155)
!166 = !DILocation(line: 173, column: 5, scope: !155)
!167 = distinct !{!167, !157, !168, !169}
!168 = !DILocation(line: 175, column: 5, scope: !151)
!169 = !{!"llvm.loop.mustprogress"}
!170 = !DILocalVariable(name: "i", scope: !171, file: !19, line: 177, type: !13)
!171 = distinct !DILexicalBlock(scope: !137, file: !19, line: 177, column: 5)
!172 = !DILocation(line: 177, column: 21, scope: !171)
!173 = !DILocation(line: 177, column: 10, scope: !171)
!174 = !DILocation(line: 177, column: 35, scope: !175)
!175 = distinct !DILexicalBlock(scope: !171, file: !19, line: 177, column: 5)
!176 = !DILocation(line: 177, column: 37, scope: !175)
!177 = !DILocation(line: 177, column: 5, scope: !171)
!178 = !DILocation(line: 178, column: 33, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !19, line: 177, column: 54)
!180 = !DILocation(line: 178, column: 31, scope: !179)
!181 = !DILocation(line: 178, column: 56, scope: !179)
!182 = !DILocation(line: 178, column: 48, scope: !179)
!183 = !DILocation(line: 178, column: 15, scope: !179)
!184 = !DILocation(line: 179, column: 5, scope: !179)
!185 = !DILocation(line: 177, column: 50, scope: !175)
!186 = !DILocation(line: 177, column: 5, scope: !175)
!187 = distinct !{!187, !177, !188, !169}
!188 = !DILocation(line: 179, column: 5, scope: !171)
!189 = !DILocation(line: 181, column: 5, scope: !137)
!190 = !DILocalVariable(name: "i", scope: !191, file: !19, line: 183, type: !13)
!191 = distinct !DILexicalBlock(scope: !137, file: !19, line: 183, column: 5)
!192 = !DILocation(line: 183, column: 21, scope: !191)
!193 = !DILocation(line: 183, column: 10, scope: !191)
!194 = !DILocation(line: 183, column: 28, scope: !195)
!195 = distinct !DILexicalBlock(scope: !191, file: !19, line: 183, column: 5)
!196 = !DILocation(line: 183, column: 30, scope: !195)
!197 = !DILocation(line: 183, column: 5, scope: !191)
!198 = !DILocation(line: 184, column: 30, scope: !199)
!199 = distinct !DILexicalBlock(scope: !195, file: !19, line: 183, column: 47)
!200 = !DILocation(line: 184, column: 28, scope: !199)
!201 = !DILocation(line: 184, column: 15, scope: !199)
!202 = !DILocation(line: 185, column: 5, scope: !199)
!203 = !DILocation(line: 183, column: 43, scope: !195)
!204 = !DILocation(line: 183, column: 5, scope: !195)
!205 = distinct !{!205, !197, !206, !169}
!206 = !DILocation(line: 185, column: 5, scope: !191)
!207 = !DILocation(line: 192, column: 5, scope: !137)
!208 = !DILocation(line: 193, column: 5, scope: !137)
!209 = !DILocation(line: 195, column: 5, scope: !137)
!210 = distinct !DISubprogram(name: "writer", scope: !19, file: !19, line: 141, type: !211, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!211 = !DISubroutineType(types: !212)
!212 = !{!5, !5}
!213 = !DILocalVariable(name: "arg", arg: 1, scope: !210, file: !19, line: 141, type: !5)
!214 = !DILocation(line: 141, column: 14, scope: !210)
!215 = !DILocalVariable(name: "tid", scope: !210, file: !19, line: 143, type: !6)
!216 = !DILocation(line: 143, column: 15, scope: !210)
!217 = !DILocation(line: 143, column: 44, scope: !210)
!218 = !DILocation(line: 143, column: 32, scope: !210)
!219 = !DILocation(line: 144, column: 20, scope: !210)
!220 = !DILocation(line: 144, column: 5, scope: !210)
!221 = !DILocation(line: 145, column: 15, scope: !210)
!222 = !DILocation(line: 145, column: 5, scope: !210)
!223 = !DILocation(line: 146, column: 20, scope: !210)
!224 = !DILocation(line: 146, column: 5, scope: !210)
!225 = !DILocation(line: 147, column: 5, scope: !210)
!226 = distinct !DISubprogram(name: "reader", scope: !19, file: !19, line: 151, type: !211, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!227 = !DILocalVariable(name: "arg", arg: 1, scope: !226, file: !19, line: 151, type: !5)
!228 = !DILocation(line: 151, column: 14, scope: !226)
!229 = !DILocalVariable(name: "tid", scope: !226, file: !19, line: 153, type: !6)
!230 = !DILocation(line: 153, column: 15, scope: !226)
!231 = !DILocation(line: 153, column: 44, scope: !226)
!232 = !DILocation(line: 153, column: 32, scope: !226)
!233 = !DILocation(line: 154, column: 20, scope: !226)
!234 = !DILocation(line: 154, column: 5, scope: !226)
!235 = !DILocation(line: 155, column: 15, scope: !226)
!236 = !DILocation(line: 155, column: 5, scope: !226)
!237 = !DILocation(line: 156, column: 20, scope: !226)
!238 = !DILocation(line: 156, column: 5, scope: !226)
!239 = !DILocation(line: 158, column: 5, scope: !226)
!240 = distinct !DISubprogram(name: "writer_acquire", scope: !55, file: !55, line: 20, type: !92, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!241 = !DILocalVariable(name: "tid", arg: 1, scope: !240, file: !55, line: 20, type: !6)
!242 = !DILocation(line: 20, column: 26, scope: !240)
!243 = !DILocation(line: 22, column: 5, scope: !240)
!244 = !DILocation(line: 22, column: 5, scope: !245)
!245 = distinct !DILexicalBlock(scope: !240, file: !55, line: 22, column: 5)
!246 = !DILocation(line: 22, column: 5, scope: !247)
!247 = distinct !DILexicalBlock(scope: !245, file: !55, line: 22, column: 5)
!248 = !DILocation(line: 22, column: 5, scope: !249)
!249 = distinct !DILexicalBlock(scope: !247, file: !55, line: 22, column: 5)
!250 = !DILocation(line: 23, column: 5, scope: !240)
!251 = !DILocation(line: 24, column: 1, scope: !240)
!252 = distinct !DISubprogram(name: "rwlock_write_acquire", scope: !57, file: !57, line: 88, type: !253, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!253 = !DISubroutineType(types: !254)
!254 = !{null, !255}
!255 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!256 = !DILocalVariable(name: "l", arg: 1, scope: !252, file: !57, line: 88, type: !255)
!257 = !DILocation(line: 88, column: 32, scope: !252)
!258 = !DILocation(line: 90, column: 33, scope: !252)
!259 = !DILocation(line: 90, column: 36, scope: !252)
!260 = !DILocation(line: 90, column: 5, scope: !252)
!261 = !DILocation(line: 91, column: 24, scope: !252)
!262 = !DILocation(line: 91, column: 27, scope: !252)
!263 = !DILocation(line: 91, column: 31, scope: !252)
!264 = !DILocation(line: 91, column: 34, scope: !252)
!265 = !DILocation(line: 91, column: 5, scope: !252)
!266 = !DILocation(line: 92, column: 1, scope: !252)
!267 = distinct !DISubprogram(name: "writer_release", scope: !55, file: !55, line: 26, type: !92, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!268 = !DILocalVariable(name: "tid", arg: 1, scope: !267, file: !55, line: 26, type: !6)
!269 = !DILocation(line: 26, column: 26, scope: !267)
!270 = !DILocation(line: 28, column: 5, scope: !267)
!271 = !DILocation(line: 28, column: 5, scope: !272)
!272 = distinct !DILexicalBlock(scope: !267, file: !55, line: 28, column: 5)
!273 = !DILocation(line: 28, column: 5, scope: !274)
!274 = distinct !DILexicalBlock(scope: !272, file: !55, line: 28, column: 5)
!275 = !DILocation(line: 28, column: 5, scope: !276)
!276 = distinct !DILexicalBlock(scope: !274, file: !55, line: 28, column: 5)
!277 = !DILocation(line: 29, column: 5, scope: !267)
!278 = !DILocation(line: 30, column: 1, scope: !267)
!279 = distinct !DISubprogram(name: "rwlock_write_release", scope: !57, file: !57, line: 120, type: !253, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!280 = !DILocalVariable(name: "l", arg: 1, scope: !279, file: !57, line: 120, type: !255)
!281 = !DILocation(line: 120, column: 32, scope: !279)
!282 = !DILocation(line: 122, column: 26, scope: !279)
!283 = !DILocation(line: 122, column: 29, scope: !279)
!284 = !DILocation(line: 122, column: 5, scope: !279)
!285 = !DILocation(line: 123, column: 24, scope: !279)
!286 = !DILocation(line: 123, column: 27, scope: !279)
!287 = !DILocation(line: 123, column: 31, scope: !279)
!288 = !DILocation(line: 123, column: 34, scope: !279)
!289 = !DILocation(line: 123, column: 5, scope: !279)
!290 = !DILocation(line: 124, column: 1, scope: !279)
!291 = distinct !DISubprogram(name: "reader_acquire", scope: !55, file: !55, line: 32, type: !92, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!292 = !DILocalVariable(name: "tid", arg: 1, scope: !291, file: !55, line: 32, type: !6)
!293 = !DILocation(line: 32, column: 26, scope: !291)
!294 = !DILocation(line: 34, column: 5, scope: !291)
!295 = !DILocation(line: 34, column: 5, scope: !296)
!296 = distinct !DILexicalBlock(scope: !291, file: !55, line: 34, column: 5)
!297 = !DILocation(line: 34, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !296, file: !55, line: 34, column: 5)
!299 = !DILocation(line: 34, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !55, line: 34, column: 5)
!301 = !DILocation(line: 35, column: 5, scope: !291)
!302 = !DILocation(line: 36, column: 1, scope: !291)
!303 = distinct !DISubprogram(name: "rwlock_read_acquire", scope: !57, file: !57, line: 131, type: !253, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!304 = !DILocalVariable(name: "l", arg: 1, scope: !303, file: !57, line: 131, type: !255)
!305 = !DILocation(line: 131, column: 31, scope: !303)
!306 = !DILocation(line: 133, column: 29, scope: !303)
!307 = !DILocation(line: 133, column: 32, scope: !303)
!308 = !DILocation(line: 133, column: 5, scope: !303)
!309 = !DILocation(line: 134, column: 24, scope: !303)
!310 = !DILocation(line: 134, column: 27, scope: !303)
!311 = !DILocation(line: 134, column: 5, scope: !303)
!312 = !DILocation(line: 135, column: 1, scope: !303)
!313 = distinct !DISubprogram(name: "reader_release", scope: !55, file: !55, line: 38, type: !92, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!314 = !DILocalVariable(name: "tid", arg: 1, scope: !313, file: !55, line: 38, type: !6)
!315 = !DILocation(line: 38, column: 26, scope: !313)
!316 = !DILocation(line: 40, column: 5, scope: !313)
!317 = !DILocation(line: 40, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !313, file: !55, line: 40, column: 5)
!319 = !DILocation(line: 40, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !318, file: !55, line: 40, column: 5)
!321 = !DILocation(line: 40, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !320, file: !55, line: 40, column: 5)
!323 = !DILocation(line: 41, column: 5, scope: !313)
!324 = !DILocation(line: 42, column: 1, scope: !313)
!325 = distinct !DISubprogram(name: "rwlock_read_release", scope: !57, file: !57, line: 157, type: !253, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!326 = !DILocalVariable(name: "l", arg: 1, scope: !325, file: !57, line: 157, type: !255)
!327 = !DILocation(line: 157, column: 31, scope: !325)
!328 = !DILocation(line: 159, column: 24, scope: !325)
!329 = !DILocation(line: 159, column: 27, scope: !325)
!330 = !DILocation(line: 159, column: 5, scope: !325)
!331 = !DILocation(line: 160, column: 1, scope: !325)
!332 = distinct !DISubprogram(name: "vatomic32_await_eq_set_rlx", scope: !333, file: !333, line: 7332, type: !334, scopeLine: 7333, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!333 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!334 = !DISubroutineType(types: !335)
!335 = !{!6, !336, !6, !6}
!336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!337 = !DILocalVariable(name: "a", arg: 1, scope: !332, file: !333, line: 7332, type: !336)
!338 = !DILocation(line: 7332, column: 41, scope: !332)
!339 = !DILocalVariable(name: "c", arg: 2, scope: !332, file: !333, line: 7332, type: !6)
!340 = !DILocation(line: 7332, column: 54, scope: !332)
!341 = !DILocalVariable(name: "v", arg: 3, scope: !332, file: !333, line: 7332, type: !6)
!342 = !DILocation(line: 7332, column: 67, scope: !332)
!343 = !DILocation(line: 7334, column: 5, scope: !332)
!344 = !DILocation(line: 7335, column: 38, scope: !345)
!345 = distinct !DILexicalBlock(scope: !332, file: !333, line: 7334, column: 8)
!346 = !DILocation(line: 7335, column: 41, scope: !345)
!347 = !DILocation(line: 7335, column: 15, scope: !345)
!348 = !DILocation(line: 7336, column: 5, scope: !345)
!349 = !DILocation(line: 7336, column: 36, scope: !332)
!350 = !DILocation(line: 7336, column: 39, scope: !332)
!351 = !DILocation(line: 7336, column: 42, scope: !332)
!352 = !DILocation(line: 7336, column: 14, scope: !332)
!353 = !DILocation(line: 7336, column: 48, scope: !332)
!354 = !DILocation(line: 7336, column: 45, scope: !332)
!355 = distinct !{!355, !343, !356, !169}
!356 = !DILocation(line: 7336, column: 49, scope: !332)
!357 = !DILocation(line: 7337, column: 12, scope: !332)
!358 = !DILocation(line: 7337, column: 5, scope: !332)
!359 = distinct !DISubprogram(name: "semaphore_acquire", scope: !69, file: !69, line: 55, type: !360, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!360 = !DISubroutineType(types: !361)
!361 = !{null, !362, !6}
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!363 = !DILocalVariable(name: "s", arg: 1, scope: !359, file: !69, line: 55, type: !362)
!364 = !DILocation(line: 55, column: 32, scope: !359)
!365 = !DILocalVariable(name: "i", arg: 2, scope: !359, file: !69, line: 55, type: !6)
!366 = !DILocation(line: 55, column: 45, scope: !359)
!367 = !DILocation(line: 60, column: 33, scope: !359)
!368 = !DILocation(line: 60, column: 36, scope: !359)
!369 = !DILocation(line: 60, column: 39, scope: !359)
!370 = !DILocation(line: 60, column: 42, scope: !359)
!371 = !DILocation(line: 60, column: 5, scope: !359)
!372 = !DILocation(line: 61, column: 1, scope: !359)
!373 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !333, file: !333, line: 4407, type: !374, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!374 = !DISubroutineType(types: !375)
!375 = !{!6, !376, !6}
!376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !377, size: 32)
!377 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !62)
!378 = !DILocalVariable(name: "a", arg: 1, scope: !373, file: !333, line: 4407, type: !376)
!379 = !DILocation(line: 4407, column: 43, scope: !373)
!380 = !DILocalVariable(name: "c", arg: 2, scope: !373, file: !333, line: 4407, type: !6)
!381 = !DILocation(line: 4407, column: 56, scope: !373)
!382 = !DILocalVariable(name: "ret", scope: !373, file: !333, line: 4409, type: !6)
!383 = !DILocation(line: 4409, column: 15, scope: !373)
!384 = !DILocation(line: 4409, column: 21, scope: !373)
!385 = !DILocalVariable(name: "o", scope: !373, file: !333, line: 4410, type: !6)
!386 = !DILocation(line: 4410, column: 15, scope: !373)
!387 = !DILocalVariable(name: "tmp", scope: !388, file: !333, line: 4411, type: !140)
!388 = distinct !DILexicalBlock(scope: !373, file: !333, line: 4411, column: 5)
!389 = !DILocation(line: 4411, column: 5, scope: !388)
!390 = !DILocation(line: 4411, column: 5, scope: !391)
!391 = distinct !DILexicalBlock(scope: !388, file: !333, line: 4411, column: 5)
!392 = !DILocation(line: 4412, column: 9, scope: !393)
!393 = distinct !DILexicalBlock(scope: !391, file: !333, line: 4411, column: 52)
!394 = !DILocation(line: 4412, column: 9, scope: !395)
!395 = distinct !DILexicalBlock(scope: !393, file: !333, line: 4412, column: 9)
!396 = !DILocation(line: 4413, column: 15, scope: !393)
!397 = !DILocation(line: 4413, column: 13, scope: !393)
!398 = distinct !{!398, !389, !399, !169}
!399 = !DILocation(line: 4414, column: 5, scope: !388)
!400 = !DILocation(line: 4415, column: 12, scope: !373)
!401 = !DILocation(line: 4415, column: 5, scope: !373)
!402 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !403, file: !403, line: 1115, type: !334, scopeLine: 1116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!403 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!404 = !DILocalVariable(name: "a", arg: 1, scope: !402, file: !403, line: 1115, type: !336)
!405 = !DILocation(line: 1115, column: 36, scope: !402)
!406 = !DILocalVariable(name: "e", arg: 2, scope: !402, file: !403, line: 1115, type: !6)
!407 = !DILocation(line: 1115, column: 49, scope: !402)
!408 = !DILocalVariable(name: "v", arg: 3, scope: !402, file: !403, line: 1115, type: !6)
!409 = !DILocation(line: 1115, column: 62, scope: !402)
!410 = !DILocalVariable(name: "exp", scope: !402, file: !403, line: 1117, type: !6)
!411 = !DILocation(line: 1117, column: 15, scope: !402)
!412 = !DILocation(line: 1117, column: 32, scope: !402)
!413 = !DILocation(line: 1118, column: 5, scope: !402)
!414 = !{i64 2147954282}
!415 = !DILocation(line: 1119, column: 34, scope: !402)
!416 = !DILocation(line: 1119, column: 37, scope: !402)
!417 = !DILocation(line: 1119, column: 58, scope: !402)
!418 = !DILocation(line: 1119, column: 5, scope: !402)
!419 = !DILocation(line: 1121, column: 5, scope: !402)
!420 = !{i64 2147954324}
!421 = !DILocation(line: 1122, column: 12, scope: !402)
!422 = !DILocation(line: 1122, column: 5, scope: !402)
!423 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !403, file: !403, line: 193, type: !424, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!424 = !DISubroutineType(types: !425)
!425 = !{!6, !376}
!426 = !DILocalVariable(name: "a", arg: 1, scope: !423, file: !403, line: 193, type: !376)
!427 = !DILocation(line: 193, column: 39, scope: !423)
!428 = !DILocation(line: 195, column: 5, scope: !423)
!429 = !{i64 2147949346}
!430 = !DILocalVariable(name: "tmp", scope: !423, file: !403, line: 196, type: !6)
!431 = !DILocation(line: 196, column: 15, scope: !423)
!432 = !DILocation(line: 196, column: 49, scope: !423)
!433 = !DILocation(line: 196, column: 52, scope: !423)
!434 = !DILocation(line: 196, column: 32, scope: !423)
!435 = !DILocation(line: 197, column: 5, scope: !423)
!436 = !{i64 2147949386}
!437 = !DILocation(line: 198, column: 12, scope: !423)
!438 = !DILocation(line: 198, column: 5, scope: !423)
!439 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !333, file: !333, line: 5445, type: !334, scopeLine: 5446, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!440 = !DILocalVariable(name: "a", arg: 1, scope: !439, file: !333, line: 5445, type: !336)
!441 = !DILocation(line: 5445, column: 41, scope: !439)
!442 = !DILocalVariable(name: "c", arg: 2, scope: !439, file: !333, line: 5445, type: !6)
!443 = !DILocation(line: 5445, column: 54, scope: !439)
!444 = !DILocalVariable(name: "v", arg: 3, scope: !439, file: !333, line: 5445, type: !6)
!445 = !DILocation(line: 5445, column: 67, scope: !439)
!446 = !DILocalVariable(name: "cur", scope: !439, file: !333, line: 5447, type: !6)
!447 = !DILocation(line: 5447, column: 15, scope: !439)
!448 = !DILocalVariable(name: "old", scope: !439, file: !333, line: 5448, type: !6)
!449 = !DILocation(line: 5448, column: 15, scope: !439)
!450 = !DILocation(line: 5448, column: 40, scope: !439)
!451 = !DILocation(line: 5448, column: 21, scope: !439)
!452 = !DILocation(line: 5449, column: 5, scope: !439)
!453 = !DILocation(line: 5450, column: 15, scope: !454)
!454 = distinct !DILexicalBlock(scope: !439, file: !333, line: 5449, column: 8)
!455 = !DILocation(line: 5450, column: 13, scope: !454)
!456 = !DILocation(line: 5451, column: 9, scope: !454)
!457 = !DILocation(line: 5451, column: 18, scope: !454)
!458 = !DILocation(line: 5451, column: 25, scope: !454)
!459 = !DILocation(line: 5451, column: 22, scope: !454)
!460 = !DILocation(line: 5451, column: 16, scope: !454)
!461 = !DILocation(line: 5452, column: 43, scope: !462)
!462 = distinct !DILexicalBlock(scope: !454, file: !333, line: 5451, column: 29)
!463 = !DILocation(line: 5452, column: 46, scope: !462)
!464 = !DILocation(line: 5452, column: 19, scope: !462)
!465 = !DILocation(line: 5452, column: 17, scope: !462)
!466 = distinct !{!466, !456, !467, !169}
!467 = !DILocation(line: 5453, column: 9, scope: !454)
!468 = !DILocation(line: 5454, column: 5, scope: !454)
!469 = !DILocation(line: 5454, column: 43, scope: !439)
!470 = !DILocation(line: 5454, column: 46, scope: !439)
!471 = !DILocation(line: 5454, column: 51, scope: !439)
!472 = !DILocation(line: 5454, column: 57, scope: !439)
!473 = !DILocation(line: 5454, column: 55, scope: !439)
!474 = !DILocation(line: 5454, column: 21, scope: !439)
!475 = !DILocation(line: 5454, column: 19, scope: !439)
!476 = !DILocation(line: 5454, column: 64, scope: !439)
!477 = !DILocation(line: 5454, column: 61, scope: !439)
!478 = distinct !{!478, !452, !479, !169}
!479 = !DILocation(line: 5454, column: 67, scope: !439)
!480 = !DILocation(line: 5455, column: 12, scope: !439)
!481 = !DILocation(line: 5455, column: 5, scope: !439)
!482 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !333, file: !333, line: 4268, type: !374, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!483 = !DILocalVariable(name: "a", arg: 1, scope: !482, file: !333, line: 4268, type: !376)
!484 = !DILocation(line: 4268, column: 44, scope: !482)
!485 = !DILocalVariable(name: "c", arg: 2, scope: !482, file: !333, line: 4268, type: !6)
!486 = !DILocation(line: 4268, column: 57, scope: !482)
!487 = !DILocalVariable(name: "cur", scope: !482, file: !333, line: 4270, type: !6)
!488 = !DILocation(line: 4270, column: 15, scope: !482)
!489 = !DILocalVariable(name: "tmp", scope: !490, file: !333, line: 4271, type: !140)
!490 = distinct !DILexicalBlock(scope: !482, file: !333, line: 4271, column: 5)
!491 = !DILocation(line: 4271, column: 5, scope: !490)
!492 = !DILocation(line: 4271, column: 5, scope: !493)
!493 = distinct !DILexicalBlock(scope: !490, file: !333, line: 4271, column: 5)
!494 = !DILocation(line: 4272, column: 9, scope: !495)
!495 = distinct !DILexicalBlock(scope: !493, file: !333, line: 4271, column: 59)
!496 = !DILocation(line: 4272, column: 9, scope: !497)
!497 = distinct !DILexicalBlock(scope: !495, file: !333, line: 4272, column: 9)
!498 = distinct !{!498, !491, !499, !169}
!499 = !DILocation(line: 4273, column: 5, scope: !490)
!500 = !DILocation(line: 4274, column: 12, scope: !482)
!501 = !DILocation(line: 4274, column: 5, scope: !482)
!502 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !403, file: !403, line: 1083, type: !334, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!503 = !DILocalVariable(name: "a", arg: 1, scope: !502, file: !403, line: 1083, type: !336)
!504 = !DILocation(line: 1083, column: 36, scope: !502)
!505 = !DILocalVariable(name: "e", arg: 2, scope: !502, file: !403, line: 1083, type: !6)
!506 = !DILocation(line: 1083, column: 49, scope: !502)
!507 = !DILocalVariable(name: "v", arg: 3, scope: !502, file: !403, line: 1083, type: !6)
!508 = !DILocation(line: 1083, column: 62, scope: !502)
!509 = !DILocalVariable(name: "exp", scope: !502, file: !403, line: 1085, type: !6)
!510 = !DILocation(line: 1085, column: 15, scope: !502)
!511 = !DILocation(line: 1085, column: 32, scope: !502)
!512 = !DILocation(line: 1086, column: 5, scope: !502)
!513 = !{i64 2147954122}
!514 = !DILocation(line: 1087, column: 34, scope: !502)
!515 = !DILocation(line: 1087, column: 37, scope: !502)
!516 = !DILocation(line: 1087, column: 58, scope: !502)
!517 = !DILocation(line: 1087, column: 5, scope: !502)
!518 = !DILocation(line: 1089, column: 5, scope: !502)
!519 = !{i64 2147954164}
!520 = !DILocation(line: 1090, column: 12, scope: !502)
!521 = !DILocation(line: 1090, column: 5, scope: !502)
!522 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !403, file: !403, line: 441, type: !523, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !336, !6}
!525 = !DILocalVariable(name: "a", arg: 1, scope: !522, file: !403, line: 441, type: !336)
!526 = !DILocation(line: 441, column: 34, scope: !522)
!527 = !DILocalVariable(name: "v", arg: 2, scope: !522, file: !403, line: 441, type: !6)
!528 = !DILocation(line: 441, column: 47, scope: !522)
!529 = !DILocation(line: 443, column: 5, scope: !522)
!530 = !{i64 2147950750}
!531 = !DILocation(line: 444, column: 23, scope: !522)
!532 = !DILocation(line: 444, column: 26, scope: !522)
!533 = !DILocation(line: 444, column: 30, scope: !522)
!534 = !DILocation(line: 444, column: 5, scope: !522)
!535 = !DILocation(line: 445, column: 5, scope: !522)
!536 = !{i64 2147950790}
!537 = !DILocation(line: 446, column: 1, scope: !522)
!538 = distinct !DISubprogram(name: "semaphore_release", scope: !69, file: !69, line: 88, type: !360, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!539 = !DILocalVariable(name: "s", arg: 1, scope: !538, file: !69, line: 88, type: !362)
!540 = !DILocation(line: 88, column: 32, scope: !538)
!541 = !DILocalVariable(name: "i", arg: 2, scope: !538, file: !69, line: 88, type: !6)
!542 = !DILocation(line: 88, column: 45, scope: !538)
!543 = !DILocation(line: 90, column: 24, scope: !538)
!544 = !DILocation(line: 90, column: 27, scope: !538)
!545 = !DILocation(line: 90, column: 30, scope: !538)
!546 = !DILocation(line: 90, column: 5, scope: !538)
!547 = !DILocation(line: 91, column: 1, scope: !538)
!548 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !333, file: !333, line: 2304, type: !523, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!549 = !DILocalVariable(name: "a", arg: 1, scope: !548, file: !333, line: 2304, type: !336)
!550 = !DILocation(line: 2304, column: 32, scope: !548)
!551 = !DILocalVariable(name: "v", arg: 2, scope: !548, file: !333, line: 2304, type: !6)
!552 = !DILocation(line: 2304, column: 45, scope: !548)
!553 = !DILocation(line: 2306, column: 33, scope: !548)
!554 = !DILocation(line: 2306, column: 36, scope: !548)
!555 = !DILocation(line: 2306, column: 11, scope: !548)
!556 = !DILocation(line: 2307, column: 1, scope: !548)
!557 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !403, file: !403, line: 2379, type: !558, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!558 = !DISubroutineType(types: !559)
!559 = !{!6, !336, !6}
!560 = !DILocalVariable(name: "a", arg: 1, scope: !557, file: !403, line: 2379, type: !336)
!561 = !DILocation(line: 2379, column: 36, scope: !557)
!562 = !DILocalVariable(name: "v", arg: 2, scope: !557, file: !403, line: 2379, type: !6)
!563 = !DILocation(line: 2379, column: 49, scope: !557)
!564 = !DILocation(line: 2381, column: 5, scope: !557)
!565 = !{i64 2147960782}
!566 = !DILocalVariable(name: "tmp", scope: !557, file: !403, line: 2382, type: !6)
!567 = !DILocation(line: 2382, column: 15, scope: !557)
!568 = !DILocation(line: 2382, column: 52, scope: !557)
!569 = !DILocation(line: 2382, column: 55, scope: !557)
!570 = !DILocation(line: 2382, column: 59, scope: !557)
!571 = !DILocation(line: 2382, column: 32, scope: !557)
!572 = !DILocation(line: 2383, column: 5, scope: !557)
!573 = !{i64 2147960822}
!574 = !DILocation(line: 2384, column: 12, scope: !557)
!575 = !DILocation(line: 2384, column: 5, scope: !557)
