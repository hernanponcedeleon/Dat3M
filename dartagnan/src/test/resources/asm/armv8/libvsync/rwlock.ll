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
@.str.2 = private unnamed_addr constant [60 x i8] c"/opt/libvsync/test/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !30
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
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !123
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
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 135, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !129
  unreachable, !dbg !129

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !133
  %8 = icmp eq i32 %7, 2, !dbg !133
  br i1 %8, label %9, label %10, !dbg !136

9:                                                ; preds = %6
  br label %11, !dbg !136

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 136, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !133
  unreachable, !dbg !133

11:                                               ; preds = %9
  ret void, !dbg !137
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !138 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !142, !DIExpression(), !148)
  call void @init(), !dbg !149
    #dbg_declare(ptr %3, !150, !DIExpression(), !152)
  store i64 0, ptr %3, align 8, !dbg !152
  br label %6, !dbg !153

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !154
  %8 = icmp ult i64 %7, 2, !dbg !156
  br i1 %8, label %9, label %18, !dbg !157

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !158
  %11 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %10, !dbg !160
  %12 = load i64, ptr %3, align 8, !dbg !161
  %13 = inttoptr i64 %12 to ptr, !dbg !162
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !163
  br label %15, !dbg !164

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !165
  %17 = add i64 %16, 1, !dbg !165
  store i64 %17, ptr %3, align 8, !dbg !165
  br label %6, !dbg !166, !llvm.loop !167

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !170, !DIExpression(), !172)
  store i64 2, ptr %4, align 8, !dbg !172
  br label %19, !dbg !173

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !174
  %21 = icmp ult i64 %20, 4, !dbg !176
  br i1 %21, label %22, label %31, !dbg !177

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !178
  %24 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %23, !dbg !180
  %25 = load i64, ptr %4, align 8, !dbg !181
  %26 = inttoptr i64 %25 to ptr, !dbg !182
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !183
  br label %28, !dbg !184

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !185
  %30 = add i64 %29, 1, !dbg !185
  store i64 %30, ptr %4, align 8, !dbg !185
  br label %19, !dbg !186, !llvm.loop !187

31:                                               ; preds = %19
  call void @post(), !dbg !189
    #dbg_declare(ptr %5, !190, !DIExpression(), !192)
  store i64 0, ptr %5, align 8, !dbg !192
  br label %32, !dbg !193

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !194
  %34 = icmp ult i64 %33, 4, !dbg !196
  br i1 %34, label %35, label %43, !dbg !197

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !198
  %37 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %36, !dbg !200
  %38 = load i64, ptr %37, align 8, !dbg !200
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !201
  br label %40, !dbg !202

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !203
  %42 = add i64 %41, 1, !dbg !203
  store i64 %42, ptr %5, align 8, !dbg !203
  br label %32, !dbg !204, !llvm.loop !205

43:                                               ; preds = %32
  call void @check(), !dbg !207
  call void @fini(), !dbg !208
  ret i32 0, !dbg !209
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !210 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !213, !DIExpression(), !214)
    #dbg_declare(ptr %3, !215, !DIExpression(), !216)
  %4 = load ptr, ptr %2, align 8, !dbg !217
  %5 = ptrtoint ptr %4 to i64, !dbg !218
  %6 = trunc i64 %5 to i32, !dbg !219
  store i32 %6, ptr %3, align 4, !dbg !216
  %7 = load i32, ptr %3, align 4, !dbg !220
  call void @writer_acquire(i32 noundef %7), !dbg !221
  %8 = load i32, ptr %3, align 4, !dbg !222
  call void @writer_cs(i32 noundef %8), !dbg !223
  %9 = load i32, ptr %3, align 4, !dbg !224
  call void @writer_release(i32 noundef %9), !dbg !225
  ret ptr null, !dbg !226
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !227 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !228, !DIExpression(), !229)
    #dbg_declare(ptr %3, !230, !DIExpression(), !231)
  %4 = load ptr, ptr %2, align 8, !dbg !232
  %5 = ptrtoint ptr %4 to i64, !dbg !233
  %6 = trunc i64 %5 to i32, !dbg !234
  store i32 %6, ptr %3, align 4, !dbg !231
  %7 = load i32, ptr %3, align 4, !dbg !235
  call void @reader_acquire(i32 noundef %7), !dbg !236
  %8 = load i32, ptr %3, align 4, !dbg !237
  call void @reader_cs(i32 noundef %8), !dbg !238
  %9 = load i32, ptr %3, align 4, !dbg !239
  call void @reader_release(i32 noundef %9), !dbg !240
  ret ptr null, !dbg !241
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !242 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !243, !DIExpression(), !244)
  br label %3, !dbg !245

3:                                                ; preds = %1
  br label %4, !dbg !246

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !248
  br label %6, !dbg !248

6:                                                ; preds = %4
  br label %7, !dbg !250

7:                                                ; preds = %6
  br label %8, !dbg !248

8:                                                ; preds = %7
  br label %9, !dbg !246

9:                                                ; preds = %8
  call void @rwlock_write_acquire(ptr noundef @lock), !dbg !252
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_write_acquire(ptr noundef %0) #0 !dbg !254 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !258, !DIExpression(), !259)
  %3 = load ptr, ptr %2, align 8, !dbg !260
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !261
  %5 = call i32 @vatomic32_await_eq_set_rlx(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !262
  %6 = load ptr, ptr %2, align 8, !dbg !263
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !264
  %8 = load ptr, ptr %2, align 8, !dbg !265
  %9 = getelementptr inbounds %struct.rwlock_s, ptr %8, i32 0, i32 0, !dbg !266
  %10 = load i32, ptr %9, align 4, !dbg !266
  call void @semaphore_acquire(ptr noundef %7, i32 noundef %10), !dbg !267
  ret void, !dbg !268
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !269 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !270, !DIExpression(), !271)
  br label %3, !dbg !272

3:                                                ; preds = %1
  br label %4, !dbg !273

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !275
  br label %6, !dbg !275

6:                                                ; preds = %4
  br label %7, !dbg !277

7:                                                ; preds = %6
  br label %8, !dbg !275

8:                                                ; preds = %7
  br label %9, !dbg !273

9:                                                ; preds = %8
  call void @rwlock_write_release(ptr noundef @lock), !dbg !279
  ret void, !dbg !280
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_write_release(ptr noundef %0) #0 !dbg !281 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !282, !DIExpression(), !283)
  %3 = load ptr, ptr %2, align 8, !dbg !284
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !285
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !286
  %5 = load ptr, ptr %2, align 8, !dbg !287
  %6 = getelementptr inbounds %struct.rwlock_s, ptr %5, i32 0, i32 2, !dbg !288
  %7 = load ptr, ptr %2, align 8, !dbg !289
  %8 = getelementptr inbounds %struct.rwlock_s, ptr %7, i32 0, i32 0, !dbg !290
  %9 = load i32, ptr %8, align 4, !dbg !290
  call void @semaphore_release(ptr noundef %6, i32 noundef %9), !dbg !291
  ret void, !dbg !292
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !293 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !294, !DIExpression(), !295)
  br label %3, !dbg !296

3:                                                ; preds = %1
  br label %4, !dbg !297

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !299
  br label %6, !dbg !299

6:                                                ; preds = %4
  br label %7, !dbg !301

7:                                                ; preds = %6
  br label %8, !dbg !299

8:                                                ; preds = %7
  br label %9, !dbg !297

9:                                                ; preds = %8
  call void @rwlock_read_acquire(ptr noundef @lock), !dbg !303
  ret void, !dbg !304
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_read_acquire(ptr noundef %0) #0 !dbg !305 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !306, !DIExpression(), !307)
  %3 = load ptr, ptr %2, align 8, !dbg !308
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !309
  %5 = call i32 @vatomic32_await_eq_rlx(ptr noundef %4, i32 noundef 0), !dbg !310
  %6 = load ptr, ptr %2, align 8, !dbg !311
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !312
  call void @semaphore_acquire(ptr noundef %7, i32 noundef 1), !dbg !313
  ret void, !dbg !314
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !315 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !316, !DIExpression(), !317)
  br label %3, !dbg !318

3:                                                ; preds = %1
  br label %4, !dbg !319

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !321
  br label %6, !dbg !321

6:                                                ; preds = %4
  br label %7, !dbg !323

7:                                                ; preds = %6
  br label %8, !dbg !321

8:                                                ; preds = %7
  br label %9, !dbg !319

9:                                                ; preds = %8
  call void @rwlock_read_release(ptr noundef @lock), !dbg !325
  ret void, !dbg !326
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rwlock_read_release(ptr noundef %0) #0 !dbg !327 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !328, !DIExpression(), !329)
  %3 = load ptr, ptr %2, align 8, !dbg !330
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 2, !dbg !331
  call void @semaphore_release(ptr noundef %4, i32 noundef 1), !dbg !332
  ret void, !dbg !333
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_set_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !334 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !339, !DIExpression(), !340)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !341, !DIExpression(), !342)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !343, !DIExpression(), !344)
  br label %7, !dbg !345

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 8, !dbg !346
  %9 = load i32, ptr %5, align 4, !dbg !348
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !349
  br label %11, !dbg !350

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8, !dbg !351
  %13 = load i32, ptr %5, align 4, !dbg !352
  %14 = load i32, ptr %6, align 4, !dbg !353
  %15 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !354
  %16 = load i32, ptr %5, align 4, !dbg !355
  %17 = icmp ne i32 %15, %16, !dbg !356
  br i1 %17, label %7, label %18, !dbg !350, !llvm.loop !357

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !359
  ret i32 %19, !dbg !360
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !361 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !365, !DIExpression(), !366)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !367, !DIExpression(), !368)
  %5 = load ptr, ptr %3, align 8, !dbg !369
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !370
  %7 = load i32, ptr %4, align 4, !dbg !371
  %8 = load i32, ptr %4, align 4, !dbg !372
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !373
  ret void, !dbg !374
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !375 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !381, !DIExpression(), !382)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !383, !DIExpression(), !384)
    #dbg_declare(ptr %5, !385, !DIExpression(), !386)
  %6 = load i32, ptr %4, align 4, !dbg !387
  %7 = load ptr, ptr %3, align 8, !dbg !388
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !389
  %9 = call i32 asm sideeffect "ldr ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !390, !srcloc !391
  store i32 %9, ptr %5, align 4, !dbg !390
  %10 = load i32, ptr %5, align 4, !dbg !392
  ret i32 %10, !dbg !393
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !394 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !396, !DIExpression(), !397)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !398, !DIExpression(), !399)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !400, !DIExpression(), !401)
    #dbg_declare(ptr %7, !402, !DIExpression(), !403)
    #dbg_declare(ptr %8, !404, !DIExpression(), !405)
  %9 = load i32, ptr %6, align 4, !dbg !406
  %10 = load i32, ptr %5, align 4, !dbg !407
  %11 = load ptr, ptr %4, align 8, !dbg !408
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !409
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !410, !srcloc !411
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !410
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !410
  store i32 %14, ptr %7, align 4, !dbg !410
  store i32 %15, ptr %8, align 4, !dbg !410
  %16 = load i32, ptr %7, align 4, !dbg !412
  ret i32 %16, !dbg !413
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !414 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !415, !DIExpression(), !416)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !417, !DIExpression(), !418)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !419, !DIExpression(), !420)
    #dbg_declare(ptr %7, !421, !DIExpression(), !422)
  store i32 0, ptr %7, align 4, !dbg !422
    #dbg_declare(ptr %8, !423, !DIExpression(), !424)
  %9 = load ptr, ptr %4, align 8, !dbg !425
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !426
  store i32 %10, ptr %8, align 4, !dbg !424
  br label %11, !dbg !427

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !428
  store i32 %12, ptr %7, align 4, !dbg !430
  br label %13, !dbg !431

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !432
  %15 = load i32, ptr %5, align 4, !dbg !433
  %16 = icmp uge i32 %14, %15, !dbg !434
  %17 = xor i1 %16, true, !dbg !435
  br i1 %17, label %18, label %22, !dbg !431

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 8, !dbg !436
  %20 = load i32, ptr %7, align 4, !dbg !438
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !439
  store i32 %21, ptr %7, align 4, !dbg !440
  br label %13, !dbg !431, !llvm.loop !441

22:                                               ; preds = %13
  br label %23, !dbg !443

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 8, !dbg !444
  %25 = load i32, ptr %7, align 4, !dbg !445
  %26 = load i32, ptr %7, align 4, !dbg !446
  %27 = load i32, ptr %6, align 4, !dbg !447
  %28 = sub i32 %26, %27, !dbg !448
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !449
  store i32 %29, ptr %8, align 4, !dbg !450
  %30 = load i32, ptr %7, align 4, !dbg !451
  %31 = icmp ne i32 %29, %30, !dbg !452
  br i1 %31, label %11, label %32, !dbg !443, !llvm.loop !453

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !455
  ret i32 %33, !dbg !456
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !457 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !460, !DIExpression(), !461)
    #dbg_declare(ptr %3, !462, !DIExpression(), !463)
  %4 = load ptr, ptr %2, align 8, !dbg !464
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !465
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !466, !srcloc !467
  store i32 %6, ptr %3, align 4, !dbg !466
  %7 = load i32, ptr %3, align 4, !dbg !468
  ret i32 %7, !dbg !469
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !470 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !471, !DIExpression(), !472)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !473, !DIExpression(), !474)
    #dbg_declare(ptr %5, !475, !DIExpression(), !476)
  %6 = load i32, ptr %4, align 4, !dbg !477
  %7 = load ptr, ptr %3, align 8, !dbg !478
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !479
  %9 = call i32 asm sideeffect "ldr ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !480, !srcloc !481
  store i32 %9, ptr %5, align 4, !dbg !480
  %10 = load i32, ptr %5, align 4, !dbg !482
  ret i32 %10, !dbg !483
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !484 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !485, !DIExpression(), !486)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !487, !DIExpression(), !488)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !489, !DIExpression(), !490)
    #dbg_declare(ptr %7, !491, !DIExpression(), !492)
    #dbg_declare(ptr %8, !493, !DIExpression(), !494)
  %9 = load i32, ptr %6, align 4, !dbg !495
  %10 = load i32, ptr %5, align 4, !dbg !496
  %11 = load ptr, ptr %4, align 8, !dbg !497
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !498
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !499, !srcloc !500
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !499
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !499
  store i32 %14, ptr %7, align 4, !dbg !499
  store i32 %15, ptr %8, align 4, !dbg !499
  %16 = load i32, ptr %7, align 4, !dbg !501
  ret i32 %16, !dbg !502
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !503 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !506, !DIExpression(), !507)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !508, !DIExpression(), !509)
  %5 = load i32, ptr %4, align 4, !dbg !510
  %6 = load ptr, ptr %3, align 8, !dbg !511
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !512
  call void asm sideeffect "str ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !513, !srcloc !514
  ret void, !dbg !515
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !516 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !517, !DIExpression(), !518)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !519, !DIExpression(), !520)
  %5 = load ptr, ptr %3, align 8, !dbg !521
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !522
  %7 = load i32, ptr %4, align 4, !dbg !523
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !524
  ret void, !dbg !525
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !526 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !527, !DIExpression(), !528)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !529, !DIExpression(), !530)
    #dbg_declare(ptr %5, !531, !DIExpression(), !532)
    #dbg_declare(ptr %6, !533, !DIExpression(), !534)
    #dbg_declare(ptr %7, !535, !DIExpression(), !536)
  %8 = load i32, ptr %4, align 4, !dbg !537
  %9 = load ptr, ptr %3, align 8, !dbg !538
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !539
  %11 = call { i32, i32, i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Aadd ${1:w}, ${0:w}, ${3:w}\0Astlxr ${2:w}, ${1:w}, $4\0Acbnz ${2:w}, 1b\0A", "=&r,=&r,=&r,=&r,*Q,3,~{memory},~{cc}"(ptr elementtype(i32) %10, i32 %8) #5, !dbg !537, !srcloc !540
  %12 = extractvalue { i32, i32, i32, i32 } %11, 0, !dbg !537
  %13 = extractvalue { i32, i32, i32, i32 } %11, 1, !dbg !537
  %14 = extractvalue { i32, i32, i32, i32 } %11, 2, !dbg !537
  %15 = extractvalue { i32, i32, i32, i32 } %11, 3, !dbg !537
  store i32 %12, ptr %5, align 4, !dbg !537
  store i32 %13, ptr %6, align 4, !dbg !537
  store i32 %14, ptr %7, align 4, !dbg !537
  store i32 %15, ptr %4, align 4, !dbg !537
  ret void, !dbg !541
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 115, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rwlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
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
!17 = !{!18, !25, !30, !35, !41, !46, !49, !54, !0, !74}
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
!55 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !56, line: 17, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/rwlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !58, line: 55, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/rwlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "da7cc8a3fa44a15d7deb7caf7af85b14")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rwlock_s", file: !58, line: 51, size: 96, elements: !60)
!60 = !{!61, !62, !68}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !59, file: !58, line: 52, baseType: !6, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "wb", scope: !59, file: !58, line: 53, baseType: !63, size: 32, align: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !64, line: 35, baseType: !65)
!64 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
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
!75 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 116, type: !6, isLocal: true, isDefinition: true)
!76 = !{i32 7, !"Dwarf Version", i32 5}
!77 = !{i32 2, !"Debug Info Version", i32 3}
!78 = !{i32 1, !"wchar_size", i32 4}
!79 = !{i32 8, !"PIC Level", i32 2}
!80 = !{i32 7, !"PIE Level", i32 2}
!81 = !{i32 7, !"uwtable", i32 2}
!82 = !{i32 7, !"frame-pointer", i32 1}
!83 = !{!"Debian clang version 19.1.7 (3+b1)"}
!84 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 59, type: !85, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DISubroutineType(types: !86)
!86 = !{null}
!87 = !DILocation(line: 61, column: 1, scope: !84)
!88 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 68, type: !85, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!89 = !DILocation(line: 70, column: 1, scope: !88)
!90 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 77, type: !85, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!91 = !DILocation(line: 79, column: 1, scope: !90)
!92 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 119, type: !93, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !6}
!95 = !{}
!96 = !DILocalVariable(name: "tid", arg: 1, scope: !92, file: !20, line: 119, type: !6)
!97 = !DILocation(line: 119, column: 21, scope: !92)
!98 = !DILocation(line: 121, column: 5, scope: !92)
!99 = !DILocation(line: 121, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !92, file: !20, line: 121, column: 5)
!101 = !DILocation(line: 121, column: 5, scope: !102)
!102 = distinct !DILexicalBlock(scope: !100, file: !20, line: 121, column: 5)
!103 = !DILocation(line: 121, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !102, file: !20, line: 121, column: 5)
!105 = !DILocation(line: 122, column: 11, scope: !92)
!106 = !DILocation(line: 123, column: 11, scope: !92)
!107 = !DILocation(line: 124, column: 1, scope: !92)
!108 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 126, type: !93, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!109 = !DILocalVariable(name: "tid", arg: 1, scope: !108, file: !20, line: 126, type: !6)
!110 = !DILocation(line: 126, column: 21, scope: !108)
!111 = !DILocation(line: 128, column: 5, scope: !108)
!112 = !DILocation(line: 128, column: 5, scope: !113)
!113 = distinct !DILexicalBlock(scope: !108, file: !20, line: 128, column: 5)
!114 = !DILocation(line: 128, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !113, file: !20, line: 128, column: 5)
!116 = !DILocation(line: 128, column: 5, scope: !117)
!117 = distinct !DILexicalBlock(scope: !115, file: !20, line: 128, column: 5)
!118 = !DILocalVariable(name: "a", scope: !108, file: !20, line: 129, type: !12)
!119 = !DILocation(line: 129, column: 14, scope: !108)
!120 = !DILocation(line: 129, column: 19, scope: !108)
!121 = !DILocation(line: 129, column: 29, scope: !108)
!122 = !DILocation(line: 129, column: 26, scope: !108)
!123 = !DILocation(line: 130, column: 5, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !20, line: 130, column: 5)
!125 = distinct !DILexicalBlock(scope: !108, file: !20, line: 130, column: 5)
!126 = !DILocation(line: 130, column: 5, scope: !125)
!127 = !DILocation(line: 131, column: 1, scope: !108)
!128 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 133, type: !85, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!129 = !DILocation(line: 135, column: 5, scope: !130)
!130 = distinct !DILexicalBlock(scope: !131, file: !20, line: 135, column: 5)
!131 = distinct !DILexicalBlock(scope: !128, file: !20, line: 135, column: 5)
!132 = !DILocation(line: 135, column: 5, scope: !131)
!133 = !DILocation(line: 136, column: 5, scope: !134)
!134 = distinct !DILexicalBlock(scope: !135, file: !20, line: 136, column: 5)
!135 = distinct !DILexicalBlock(scope: !128, file: !20, line: 136, column: 5)
!136 = !DILocation(line: 136, column: 5, scope: !135)
!137 = !DILocation(line: 137, column: 1, scope: !128)
!138 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 162, type: !139, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!139 = !DISubroutineType(types: !140)
!140 = !{!141}
!141 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!142 = !DILocalVariable(name: "t", scope: !138, file: !20, line: 164, type: !143)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 256, elements: !146)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !145, line: 27, baseType: !16)
!145 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!146 = !{!147}
!147 = !DISubrange(count: 4)
!148 = !DILocation(line: 164, column: 15, scope: !138)
!149 = !DILocation(line: 171, column: 5, scope: !138)
!150 = !DILocalVariable(name: "i", scope: !151, file: !20, line: 173, type: !13)
!151 = distinct !DILexicalBlock(scope: !138, file: !20, line: 173, column: 5)
!152 = !DILocation(line: 173, column: 21, scope: !151)
!153 = !DILocation(line: 173, column: 10, scope: !151)
!154 = !DILocation(line: 173, column: 28, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !20, line: 173, column: 5)
!156 = !DILocation(line: 173, column: 30, scope: !155)
!157 = !DILocation(line: 173, column: 5, scope: !151)
!158 = !DILocation(line: 174, column: 33, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !20, line: 173, column: 47)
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
!170 = !DILocalVariable(name: "i", scope: !171, file: !20, line: 177, type: !13)
!171 = distinct !DILexicalBlock(scope: !138, file: !20, line: 177, column: 5)
!172 = !DILocation(line: 177, column: 21, scope: !171)
!173 = !DILocation(line: 177, column: 10, scope: !171)
!174 = !DILocation(line: 177, column: 35, scope: !175)
!175 = distinct !DILexicalBlock(scope: !171, file: !20, line: 177, column: 5)
!176 = !DILocation(line: 177, column: 37, scope: !175)
!177 = !DILocation(line: 177, column: 5, scope: !171)
!178 = !DILocation(line: 178, column: 33, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !20, line: 177, column: 54)
!180 = !DILocation(line: 178, column: 31, scope: !179)
!181 = !DILocation(line: 178, column: 56, scope: !179)
!182 = !DILocation(line: 178, column: 48, scope: !179)
!183 = !DILocation(line: 178, column: 15, scope: !179)
!184 = !DILocation(line: 179, column: 5, scope: !179)
!185 = !DILocation(line: 177, column: 50, scope: !175)
!186 = !DILocation(line: 177, column: 5, scope: !175)
!187 = distinct !{!187, !177, !188, !169}
!188 = !DILocation(line: 179, column: 5, scope: !171)
!189 = !DILocation(line: 181, column: 5, scope: !138)
!190 = !DILocalVariable(name: "i", scope: !191, file: !20, line: 183, type: !13)
!191 = distinct !DILexicalBlock(scope: !138, file: !20, line: 183, column: 5)
!192 = !DILocation(line: 183, column: 21, scope: !191)
!193 = !DILocation(line: 183, column: 10, scope: !191)
!194 = !DILocation(line: 183, column: 28, scope: !195)
!195 = distinct !DILexicalBlock(scope: !191, file: !20, line: 183, column: 5)
!196 = !DILocation(line: 183, column: 30, scope: !195)
!197 = !DILocation(line: 183, column: 5, scope: !191)
!198 = !DILocation(line: 184, column: 30, scope: !199)
!199 = distinct !DILexicalBlock(scope: !195, file: !20, line: 183, column: 47)
!200 = !DILocation(line: 184, column: 28, scope: !199)
!201 = !DILocation(line: 184, column: 15, scope: !199)
!202 = !DILocation(line: 185, column: 5, scope: !199)
!203 = !DILocation(line: 183, column: 43, scope: !195)
!204 = !DILocation(line: 183, column: 5, scope: !195)
!205 = distinct !{!205, !197, !206, !169}
!206 = !DILocation(line: 185, column: 5, scope: !191)
!207 = !DILocation(line: 192, column: 5, scope: !138)
!208 = !DILocation(line: 193, column: 5, scope: !138)
!209 = !DILocation(line: 195, column: 5, scope: !138)
!210 = distinct !DISubprogram(name: "writer", scope: !20, file: !20, line: 141, type: !211, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!211 = !DISubroutineType(types: !212)
!212 = !{!5, !5}
!213 = !DILocalVariable(name: "arg", arg: 1, scope: !210, file: !20, line: 141, type: !5)
!214 = !DILocation(line: 141, column: 14, scope: !210)
!215 = !DILocalVariable(name: "tid", scope: !210, file: !20, line: 143, type: !6)
!216 = !DILocation(line: 143, column: 15, scope: !210)
!217 = !DILocation(line: 143, column: 44, scope: !210)
!218 = !DILocation(line: 143, column: 32, scope: !210)
!219 = !DILocation(line: 143, column: 21, scope: !210)
!220 = !DILocation(line: 144, column: 20, scope: !210)
!221 = !DILocation(line: 144, column: 5, scope: !210)
!222 = !DILocation(line: 145, column: 15, scope: !210)
!223 = !DILocation(line: 145, column: 5, scope: !210)
!224 = !DILocation(line: 146, column: 20, scope: !210)
!225 = !DILocation(line: 146, column: 5, scope: !210)
!226 = !DILocation(line: 147, column: 5, scope: !210)
!227 = distinct !DISubprogram(name: "reader", scope: !20, file: !20, line: 151, type: !211, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!228 = !DILocalVariable(name: "arg", arg: 1, scope: !227, file: !20, line: 151, type: !5)
!229 = !DILocation(line: 151, column: 14, scope: !227)
!230 = !DILocalVariable(name: "tid", scope: !227, file: !20, line: 153, type: !6)
!231 = !DILocation(line: 153, column: 15, scope: !227)
!232 = !DILocation(line: 153, column: 44, scope: !227)
!233 = !DILocation(line: 153, column: 32, scope: !227)
!234 = !DILocation(line: 153, column: 21, scope: !227)
!235 = !DILocation(line: 154, column: 20, scope: !227)
!236 = !DILocation(line: 154, column: 5, scope: !227)
!237 = !DILocation(line: 155, column: 15, scope: !227)
!238 = !DILocation(line: 155, column: 5, scope: !227)
!239 = !DILocation(line: 156, column: 20, scope: !227)
!240 = !DILocation(line: 156, column: 5, scope: !227)
!241 = !DILocation(line: 158, column: 5, scope: !227)
!242 = distinct !DISubprogram(name: "writer_acquire", scope: !56, file: !56, line: 20, type: !93, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!243 = !DILocalVariable(name: "tid", arg: 1, scope: !242, file: !56, line: 20, type: !6)
!244 = !DILocation(line: 20, column: 26, scope: !242)
!245 = !DILocation(line: 22, column: 5, scope: !242)
!246 = !DILocation(line: 22, column: 5, scope: !247)
!247 = distinct !DILexicalBlock(scope: !242, file: !56, line: 22, column: 5)
!248 = !DILocation(line: 22, column: 5, scope: !249)
!249 = distinct !DILexicalBlock(scope: !247, file: !56, line: 22, column: 5)
!250 = !DILocation(line: 22, column: 5, scope: !251)
!251 = distinct !DILexicalBlock(scope: !249, file: !56, line: 22, column: 5)
!252 = !DILocation(line: 23, column: 5, scope: !242)
!253 = !DILocation(line: 24, column: 1, scope: !242)
!254 = distinct !DISubprogram(name: "rwlock_write_acquire", scope: !58, file: !58, line: 88, type: !255, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!255 = !DISubroutineType(types: !256)
!256 = !{null, !257}
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!258 = !DILocalVariable(name: "l", arg: 1, scope: !254, file: !58, line: 88, type: !257)
!259 = !DILocation(line: 88, column: 32, scope: !254)
!260 = !DILocation(line: 90, column: 33, scope: !254)
!261 = !DILocation(line: 90, column: 36, scope: !254)
!262 = !DILocation(line: 90, column: 5, scope: !254)
!263 = !DILocation(line: 91, column: 24, scope: !254)
!264 = !DILocation(line: 91, column: 27, scope: !254)
!265 = !DILocation(line: 91, column: 31, scope: !254)
!266 = !DILocation(line: 91, column: 34, scope: !254)
!267 = !DILocation(line: 91, column: 5, scope: !254)
!268 = !DILocation(line: 92, column: 1, scope: !254)
!269 = distinct !DISubprogram(name: "writer_release", scope: !56, file: !56, line: 26, type: !93, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!270 = !DILocalVariable(name: "tid", arg: 1, scope: !269, file: !56, line: 26, type: !6)
!271 = !DILocation(line: 26, column: 26, scope: !269)
!272 = !DILocation(line: 28, column: 5, scope: !269)
!273 = !DILocation(line: 28, column: 5, scope: !274)
!274 = distinct !DILexicalBlock(scope: !269, file: !56, line: 28, column: 5)
!275 = !DILocation(line: 28, column: 5, scope: !276)
!276 = distinct !DILexicalBlock(scope: !274, file: !56, line: 28, column: 5)
!277 = !DILocation(line: 28, column: 5, scope: !278)
!278 = distinct !DILexicalBlock(scope: !276, file: !56, line: 28, column: 5)
!279 = !DILocation(line: 29, column: 5, scope: !269)
!280 = !DILocation(line: 30, column: 1, scope: !269)
!281 = distinct !DISubprogram(name: "rwlock_write_release", scope: !58, file: !58, line: 120, type: !255, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!282 = !DILocalVariable(name: "l", arg: 1, scope: !281, file: !58, line: 120, type: !257)
!283 = !DILocation(line: 120, column: 32, scope: !281)
!284 = !DILocation(line: 122, column: 26, scope: !281)
!285 = !DILocation(line: 122, column: 29, scope: !281)
!286 = !DILocation(line: 122, column: 5, scope: !281)
!287 = !DILocation(line: 123, column: 24, scope: !281)
!288 = !DILocation(line: 123, column: 27, scope: !281)
!289 = !DILocation(line: 123, column: 31, scope: !281)
!290 = !DILocation(line: 123, column: 34, scope: !281)
!291 = !DILocation(line: 123, column: 5, scope: !281)
!292 = !DILocation(line: 124, column: 1, scope: !281)
!293 = distinct !DISubprogram(name: "reader_acquire", scope: !56, file: !56, line: 32, type: !93, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!294 = !DILocalVariable(name: "tid", arg: 1, scope: !293, file: !56, line: 32, type: !6)
!295 = !DILocation(line: 32, column: 26, scope: !293)
!296 = !DILocation(line: 34, column: 5, scope: !293)
!297 = !DILocation(line: 34, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !293, file: !56, line: 34, column: 5)
!299 = !DILocation(line: 34, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !56, line: 34, column: 5)
!301 = !DILocation(line: 34, column: 5, scope: !302)
!302 = distinct !DILexicalBlock(scope: !300, file: !56, line: 34, column: 5)
!303 = !DILocation(line: 35, column: 5, scope: !293)
!304 = !DILocation(line: 36, column: 1, scope: !293)
!305 = distinct !DISubprogram(name: "rwlock_read_acquire", scope: !58, file: !58, line: 131, type: !255, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!306 = !DILocalVariable(name: "l", arg: 1, scope: !305, file: !58, line: 131, type: !257)
!307 = !DILocation(line: 131, column: 31, scope: !305)
!308 = !DILocation(line: 133, column: 29, scope: !305)
!309 = !DILocation(line: 133, column: 32, scope: !305)
!310 = !DILocation(line: 133, column: 5, scope: !305)
!311 = !DILocation(line: 134, column: 24, scope: !305)
!312 = !DILocation(line: 134, column: 27, scope: !305)
!313 = !DILocation(line: 134, column: 5, scope: !305)
!314 = !DILocation(line: 135, column: 1, scope: !305)
!315 = distinct !DISubprogram(name: "reader_release", scope: !56, file: !56, line: 38, type: !93, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !95)
!316 = !DILocalVariable(name: "tid", arg: 1, scope: !315, file: !56, line: 38, type: !6)
!317 = !DILocation(line: 38, column: 26, scope: !315)
!318 = !DILocation(line: 40, column: 5, scope: !315)
!319 = !DILocation(line: 40, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !315, file: !56, line: 40, column: 5)
!321 = !DILocation(line: 40, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !320, file: !56, line: 40, column: 5)
!323 = !DILocation(line: 40, column: 5, scope: !324)
!324 = distinct !DILexicalBlock(scope: !322, file: !56, line: 40, column: 5)
!325 = !DILocation(line: 41, column: 5, scope: !315)
!326 = !DILocation(line: 42, column: 1, scope: !315)
!327 = distinct !DISubprogram(name: "rwlock_read_release", scope: !58, file: !58, line: 157, type: !255, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!328 = !DILocalVariable(name: "l", arg: 1, scope: !327, file: !58, line: 157, type: !257)
!329 = !DILocation(line: 157, column: 31, scope: !327)
!330 = !DILocation(line: 159, column: 24, scope: !327)
!331 = !DILocation(line: 159, column: 27, scope: !327)
!332 = !DILocation(line: 159, column: 5, scope: !327)
!333 = !DILocation(line: 160, column: 1, scope: !327)
!334 = distinct !DISubprogram(name: "vatomic32_await_eq_set_rlx", scope: !335, file: !335, line: 7332, type: !336, scopeLine: 7333, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!335 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!336 = !DISubroutineType(types: !337)
!337 = !{!6, !338, !6, !6}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!339 = !DILocalVariable(name: "a", arg: 1, scope: !334, file: !335, line: 7332, type: !338)
!340 = !DILocation(line: 7332, column: 41, scope: !334)
!341 = !DILocalVariable(name: "c", arg: 2, scope: !334, file: !335, line: 7332, type: !6)
!342 = !DILocation(line: 7332, column: 54, scope: !334)
!343 = !DILocalVariable(name: "v", arg: 3, scope: !334, file: !335, line: 7332, type: !6)
!344 = !DILocation(line: 7332, column: 67, scope: !334)
!345 = !DILocation(line: 7334, column: 5, scope: !334)
!346 = !DILocation(line: 7335, column: 38, scope: !347)
!347 = distinct !DILexicalBlock(scope: !334, file: !335, line: 7334, column: 8)
!348 = !DILocation(line: 7335, column: 41, scope: !347)
!349 = !DILocation(line: 7335, column: 15, scope: !347)
!350 = !DILocation(line: 7336, column: 5, scope: !347)
!351 = !DILocation(line: 7336, column: 36, scope: !334)
!352 = !DILocation(line: 7336, column: 39, scope: !334)
!353 = !DILocation(line: 7336, column: 42, scope: !334)
!354 = !DILocation(line: 7336, column: 14, scope: !334)
!355 = !DILocation(line: 7336, column: 48, scope: !334)
!356 = !DILocation(line: 7336, column: 45, scope: !334)
!357 = distinct !{!357, !345, !358, !169}
!358 = !DILocation(line: 7336, column: 49, scope: !334)
!359 = !DILocation(line: 7337, column: 12, scope: !334)
!360 = !DILocation(line: 7337, column: 5, scope: !334)
!361 = distinct !DISubprogram(name: "semaphore_acquire", scope: !70, file: !70, line: 55, type: !362, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!362 = !DISubroutineType(types: !363)
!363 = !{null, !364, !6}
!364 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!365 = !DILocalVariable(name: "s", arg: 1, scope: !361, file: !70, line: 55, type: !364)
!366 = !DILocation(line: 55, column: 32, scope: !361)
!367 = !DILocalVariable(name: "i", arg: 2, scope: !361, file: !70, line: 55, type: !6)
!368 = !DILocation(line: 55, column: 45, scope: !361)
!369 = !DILocation(line: 60, column: 33, scope: !361)
!370 = !DILocation(line: 60, column: 36, scope: !361)
!371 = !DILocation(line: 60, column: 39, scope: !361)
!372 = !DILocation(line: 60, column: 42, scope: !361)
!373 = !DILocation(line: 60, column: 5, scope: !361)
!374 = !DILocation(line: 61, column: 1, scope: !361)
!375 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !376, file: !376, line: 884, type: !377, scopeLine: 885, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!376 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!377 = !DISubroutineType(types: !378)
!378 = !{!6, !379, !6}
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !380, size: 64)
!380 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !63)
!381 = !DILocalVariable(name: "a", arg: 1, scope: !375, file: !376, line: 884, type: !379)
!382 = !DILocation(line: 884, column: 43, scope: !375)
!383 = !DILocalVariable(name: "v", arg: 2, scope: !375, file: !376, line: 884, type: !6)
!384 = !DILocation(line: 884, column: 56, scope: !375)
!385 = !DILocalVariable(name: "val", scope: !375, file: !376, line: 886, type: !6)
!386 = !DILocation(line: 886, column: 15, scope: !375)
!387 = !DILocation(line: 900, column: 21, scope: !375)
!388 = !DILocation(line: 900, column: 33, scope: !375)
!389 = !DILocation(line: 900, column: 36, scope: !375)
!390 = !DILocation(line: 887, column: 5, scope: !375)
!391 = !{i64 420026, i64 420057, i64 420090, i64 420110, i64 420127, i64 420148, i64 420163, i64 420179, i64 420210, i64 420244, i64 420264}
!392 = !DILocation(line: 902, column: 12, scope: !375)
!393 = !DILocation(line: 902, column: 5, scope: !375)
!394 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !395, file: !395, line: 362, type: !336, scopeLine: 363, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!395 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!396 = !DILocalVariable(name: "a", arg: 1, scope: !394, file: !395, line: 362, type: !338)
!397 = !DILocation(line: 362, column: 36, scope: !394)
!398 = !DILocalVariable(name: "e", arg: 2, scope: !394, file: !395, line: 362, type: !6)
!399 = !DILocation(line: 362, column: 49, scope: !394)
!400 = !DILocalVariable(name: "v", arg: 3, scope: !394, file: !395, line: 362, type: !6)
!401 = !DILocation(line: 362, column: 62, scope: !394)
!402 = !DILocalVariable(name: "oldv", scope: !394, file: !395, line: 364, type: !6)
!403 = !DILocation(line: 364, column: 15, scope: !394)
!404 = !DILocalVariable(name: "tmp", scope: !394, file: !395, line: 365, type: !6)
!405 = !DILocation(line: 365, column: 15, scope: !394)
!406 = !DILocation(line: 376, column: 22, scope: !394)
!407 = !DILocation(line: 376, column: 36, scope: !394)
!408 = !DILocation(line: 376, column: 48, scope: !394)
!409 = !DILocation(line: 376, column: 51, scope: !394)
!410 = !DILocation(line: 366, column: 5, scope: !394)
!411 = !{i64 464686, i64 464720, i64 464735, i64 464767, i64 464801, i64 464821, i64 464863, i64 464892}
!412 = !DILocation(line: 378, column: 12, scope: !394)
!413 = !DILocation(line: 378, column: 5, scope: !394)
!414 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !335, file: !335, line: 5445, type: !336, scopeLine: 5446, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!415 = !DILocalVariable(name: "a", arg: 1, scope: !414, file: !335, line: 5445, type: !338)
!416 = !DILocation(line: 5445, column: 41, scope: !414)
!417 = !DILocalVariable(name: "c", arg: 2, scope: !414, file: !335, line: 5445, type: !6)
!418 = !DILocation(line: 5445, column: 54, scope: !414)
!419 = !DILocalVariable(name: "v", arg: 3, scope: !414, file: !335, line: 5445, type: !6)
!420 = !DILocation(line: 5445, column: 67, scope: !414)
!421 = !DILocalVariable(name: "cur", scope: !414, file: !335, line: 5447, type: !6)
!422 = !DILocation(line: 5447, column: 15, scope: !414)
!423 = !DILocalVariable(name: "old", scope: !414, file: !335, line: 5448, type: !6)
!424 = !DILocation(line: 5448, column: 15, scope: !414)
!425 = !DILocation(line: 5448, column: 40, scope: !414)
!426 = !DILocation(line: 5448, column: 21, scope: !414)
!427 = !DILocation(line: 5449, column: 5, scope: !414)
!428 = !DILocation(line: 5450, column: 15, scope: !429)
!429 = distinct !DILexicalBlock(scope: !414, file: !335, line: 5449, column: 8)
!430 = !DILocation(line: 5450, column: 13, scope: !429)
!431 = !DILocation(line: 5451, column: 9, scope: !429)
!432 = !DILocation(line: 5451, column: 18, scope: !429)
!433 = !DILocation(line: 5451, column: 25, scope: !429)
!434 = !DILocation(line: 5451, column: 22, scope: !429)
!435 = !DILocation(line: 5451, column: 16, scope: !429)
!436 = !DILocation(line: 5452, column: 43, scope: !437)
!437 = distinct !DILexicalBlock(scope: !429, file: !335, line: 5451, column: 29)
!438 = !DILocation(line: 5452, column: 46, scope: !437)
!439 = !DILocation(line: 5452, column: 19, scope: !437)
!440 = !DILocation(line: 5452, column: 17, scope: !437)
!441 = distinct !{!441, !431, !442, !169}
!442 = !DILocation(line: 5453, column: 9, scope: !429)
!443 = !DILocation(line: 5454, column: 5, scope: !429)
!444 = !DILocation(line: 5454, column: 43, scope: !414)
!445 = !DILocation(line: 5454, column: 46, scope: !414)
!446 = !DILocation(line: 5454, column: 51, scope: !414)
!447 = !DILocation(line: 5454, column: 57, scope: !414)
!448 = !DILocation(line: 5454, column: 55, scope: !414)
!449 = !DILocation(line: 5454, column: 21, scope: !414)
!450 = !DILocation(line: 5454, column: 19, scope: !414)
!451 = !DILocation(line: 5454, column: 64, scope: !414)
!452 = !DILocation(line: 5454, column: 61, scope: !414)
!453 = distinct !{!453, !427, !454, !169}
!454 = !DILocation(line: 5454, column: 67, scope: !414)
!455 = !DILocation(line: 5455, column: 12, scope: !414)
!456 = !DILocation(line: 5455, column: 5, scope: !414)
!457 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !376, file: !376, line: 102, type: !458, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!458 = !DISubroutineType(types: !459)
!459 = !{!6, !379}
!460 = !DILocalVariable(name: "a", arg: 1, scope: !457, file: !376, line: 102, type: !379)
!461 = !DILocation(line: 102, column: 39, scope: !457)
!462 = !DILocalVariable(name: "val", scope: !457, file: !376, line: 104, type: !6)
!463 = !DILocation(line: 104, column: 15, scope: !457)
!464 = !DILocation(line: 107, column: 32, scope: !457)
!465 = !DILocation(line: 107, column: 35, scope: !457)
!466 = !DILocation(line: 105, column: 5, scope: !457)
!467 = !{i64 398229}
!468 = !DILocation(line: 109, column: 12, scope: !457)
!469 = !DILocation(line: 109, column: 5, scope: !457)
!470 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !376, file: !376, line: 928, type: !377, scopeLine: 929, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!471 = !DILocalVariable(name: "a", arg: 1, scope: !470, file: !376, line: 928, type: !379)
!472 = !DILocation(line: 928, column: 44, scope: !470)
!473 = !DILocalVariable(name: "v", arg: 2, scope: !470, file: !376, line: 928, type: !6)
!474 = !DILocation(line: 928, column: 57, scope: !470)
!475 = !DILocalVariable(name: "val", scope: !470, file: !376, line: 930, type: !6)
!476 = !DILocation(line: 930, column: 15, scope: !470)
!477 = !DILocation(line: 944, column: 21, scope: !470)
!478 = !DILocation(line: 944, column: 33, scope: !470)
!479 = !DILocation(line: 944, column: 36, scope: !470)
!480 = !DILocation(line: 931, column: 5, scope: !470)
!481 = !{i64 421180, i64 421211, i64 421244, i64 421264, i64 421281, i64 421302, i64 421317, i64 421333, i64 421364, i64 421398, i64 421418}
!482 = !DILocation(line: 946, column: 12, scope: !470)
!483 = !DILocation(line: 946, column: 5, scope: !470)
!484 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !395, file: !395, line: 312, type: !336, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!485 = !DILocalVariable(name: "a", arg: 1, scope: !484, file: !395, line: 312, type: !338)
!486 = !DILocation(line: 312, column: 36, scope: !484)
!487 = !DILocalVariable(name: "e", arg: 2, scope: !484, file: !395, line: 312, type: !6)
!488 = !DILocation(line: 312, column: 49, scope: !484)
!489 = !DILocalVariable(name: "v", arg: 3, scope: !484, file: !395, line: 312, type: !6)
!490 = !DILocation(line: 312, column: 62, scope: !484)
!491 = !DILocalVariable(name: "oldv", scope: !484, file: !395, line: 314, type: !6)
!492 = !DILocation(line: 314, column: 15, scope: !484)
!493 = !DILocalVariable(name: "tmp", scope: !484, file: !395, line: 315, type: !6)
!494 = !DILocation(line: 315, column: 15, scope: !484)
!495 = !DILocation(line: 326, column: 22, scope: !484)
!496 = !DILocation(line: 326, column: 36, scope: !484)
!497 = !DILocation(line: 326, column: 48, scope: !484)
!498 = !DILocation(line: 326, column: 51, scope: !484)
!499 = !DILocation(line: 316, column: 5, scope: !484)
!500 = !{i64 463134, i64 463168, i64 463183, i64 463216, i64 463250, i64 463270, i64 463312, i64 463341}
!501 = !DILocation(line: 328, column: 12, scope: !484)
!502 = !DILocation(line: 328, column: 5, scope: !484)
!503 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !376, file: !376, line: 242, type: !504, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!504 = !DISubroutineType(types: !505)
!505 = !{null, !338, !6}
!506 = !DILocalVariable(name: "a", arg: 1, scope: !503, file: !376, line: 242, type: !338)
!507 = !DILocation(line: 242, column: 34, scope: !503)
!508 = !DILocalVariable(name: "v", arg: 2, scope: !503, file: !376, line: 242, type: !6)
!509 = !DILocation(line: 242, column: 47, scope: !503)
!510 = !DILocation(line: 246, column: 32, scope: !503)
!511 = !DILocation(line: 246, column: 44, scope: !503)
!512 = !DILocation(line: 246, column: 47, scope: !503)
!513 = !DILocation(line: 244, column: 5, scope: !503)
!514 = !{i64 402613}
!515 = !DILocation(line: 248, column: 1, scope: !503)
!516 = distinct !DISubprogram(name: "semaphore_release", scope: !70, file: !70, line: 88, type: !362, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!517 = !DILocalVariable(name: "s", arg: 1, scope: !516, file: !70, line: 88, type: !364)
!518 = !DILocation(line: 88, column: 32, scope: !516)
!519 = !DILocalVariable(name: "i", arg: 2, scope: !516, file: !70, line: 88, type: !6)
!520 = !DILocation(line: 88, column: 45, scope: !516)
!521 = !DILocation(line: 90, column: 24, scope: !516)
!522 = !DILocation(line: 90, column: 27, scope: !516)
!523 = !DILocation(line: 90, column: 30, scope: !516)
!524 = !DILocation(line: 90, column: 5, scope: !516)
!525 = !DILocation(line: 91, column: 1, scope: !516)
!526 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !395, file: !395, line: 2123, type: !504, scopeLine: 2124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !95)
!527 = !DILocalVariable(name: "a", arg: 1, scope: !526, file: !395, line: 2123, type: !338)
!528 = !DILocation(line: 2123, column: 32, scope: !526)
!529 = !DILocalVariable(name: "v", arg: 2, scope: !526, file: !395, line: 2123, type: !6)
!530 = !DILocation(line: 2123, column: 45, scope: !526)
!531 = !DILocalVariable(name: "oldv", scope: !526, file: !395, line: 2125, type: !6)
!532 = !DILocation(line: 2125, column: 15, scope: !526)
!533 = !DILocalVariable(name: "newv", scope: !526, file: !395, line: 2126, type: !6)
!534 = !DILocation(line: 2126, column: 15, scope: !526)
!535 = !DILocalVariable(name: "tmp", scope: !526, file: !395, line: 2127, type: !6)
!536 = !DILocation(line: 2127, column: 15, scope: !526)
!537 = !DILocation(line: 2128, column: 5, scope: !526)
!538 = !DILocation(line: 2136, column: 19, scope: !526)
!539 = !DILocation(line: 2136, column: 22, scope: !526)
!540 = !{i64 517634, i64 517668, i64 517683, i64 517715, i64 517757, i64 517799}
!541 = !DILocation(line: 2138, column: 1, scope: !526)
