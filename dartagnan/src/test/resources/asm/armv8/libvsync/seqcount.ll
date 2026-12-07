; ModuleID = '/opt/libvsync/test/spinlock/seqcount.c'
source_filename = "/opt/libvsync/test/spinlock/seqcount.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.vatomic32_s = type { i32 }

@g_seq_cnt = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !41
@g_cs_y = dso_local global i32 0, align 4, !dbg !43
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [39 x i8] c"/opt/libvsync/test/spinlock/seqcount.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [14 x i8] c"(s >> 1) == a\00", align 1, !dbg !36

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !60 {
  ret void, !dbg !64
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !65 {
  ret void, !dbg !66
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !67 {
  ret void, !dbg !68
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !69 {
  ret void, !dbg !70
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !71 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !75, !DIExpression(), !76)
  br label %3, !dbg !77

3:                                                ; preds = %1
  br label %4, !dbg !78

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !80
  br label %6, !dbg !80

6:                                                ; preds = %4
  br label %7, !dbg !82

7:                                                ; preds = %6
  br label %8, !dbg !80

8:                                                ; preds = %7
  br label %9, !dbg !78

9:                                                ; preds = %8
  ret void, !dbg !84
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !85 {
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
  ret void, !dbg !95
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !96 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !97, !DIExpression(), !98)
  br label %3, !dbg !99

3:                                                ; preds = %1
  br label %4, !dbg !100

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !102
  br label %6, !dbg !102

6:                                                ; preds = %4
  br label %7, !dbg !104

7:                                                ; preds = %6
  br label %8, !dbg !102

8:                                                ; preds = %7
  br label %9, !dbg !100

9:                                                ; preds = %8
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !107 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !108, !DIExpression(), !109)
  br label %3, !dbg !110

3:                                                ; preds = %1
  br label %4, !dbg !111

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !113
  br label %6, !dbg !113

6:                                                ; preds = %4
  br label %7, !dbg !115

7:                                                ; preds = %6
  br label %8, !dbg !113

8:                                                ; preds = %7
  br label %9, !dbg !111

9:                                                ; preds = %8
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !118 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !122, !DIExpression(), !128)
  call void @init(), !dbg !129
  call void @verification_loop_bound(i32 noundef 2), !dbg !130
    #dbg_declare(ptr %3, !131, !DIExpression(), !133)
  store i64 0, ptr %3, align 8, !dbg !133
  br label %6, !dbg !134

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !135
  %8 = icmp ult i64 %7, 1, !dbg !137
  br i1 %8, label %9, label %18, !dbg !138

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !139
  %11 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %10, !dbg !141
  %12 = load i64, ptr %3, align 8, !dbg !142
  %13 = inttoptr i64 %12 to ptr, !dbg !143
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !144
  br label %15, !dbg !145

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !146
  %17 = add i64 %16, 1, !dbg !146
  store i64 %17, ptr %3, align 8, !dbg !146
  br label %6, !dbg !147, !llvm.loop !148

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 4), !dbg !151
    #dbg_declare(ptr %4, !152, !DIExpression(), !154)
  store i64 1, ptr %4, align 8, !dbg !154
  br label %19, !dbg !155

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !156
  %21 = icmp ult i64 %20, 3, !dbg !158
  br i1 %21, label %22, label %31, !dbg !159

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !160
  %24 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %23, !dbg !162
  %25 = load i64, ptr %4, align 8, !dbg !163
  %26 = inttoptr i64 %25 to ptr, !dbg !164
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !165
  br label %28, !dbg !166

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !167
  %30 = add i64 %29, 1, !dbg !167
  store i64 %30, ptr %4, align 8, !dbg !167
  br label %19, !dbg !168, !llvm.loop !169

31:                                               ; preds = %19
  call void @post(), !dbg !171
  call void @verification_loop_bound(i32 noundef 4), !dbg !172
    #dbg_declare(ptr %5, !173, !DIExpression(), !175)
  store i64 0, ptr %5, align 8, !dbg !175
  br label %32, !dbg !176

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !177
  %34 = icmp ult i64 %33, 3, !dbg !179
  br i1 %34, label %35, label %43, !dbg !180

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !181
  %37 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %36, !dbg !183
  %38 = load i64, ptr %37, align 8, !dbg !183
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !184
  br label %40, !dbg !185

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !186
  %42 = add i64 %41, 1, !dbg !186
  store i64 %42, ptr %5, align 8, !dbg !186
  br label %32, !dbg !187, !llvm.loop !188

43:                                               ; preds = %32
  call void @check(), !dbg !190
  call void @fini(), !dbg !191
  ret i32 0, !dbg !192
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !193 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !195, !DIExpression(), !196)
  %3 = load i32, ptr %2, align 4, !dbg !197
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !198
  ret void, !dbg !199
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !200 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !203, !DIExpression(), !204)
    #dbg_declare(ptr %3, !205, !DIExpression(), !206)
  %4 = load ptr, ptr %2, align 8, !dbg !207
  %5 = ptrtoint ptr %4 to i64, !dbg !208
  %6 = trunc i64 %5 to i32, !dbg !209
  store i32 %6, ptr %3, align 4, !dbg !206
  %7 = load i32, ptr %3, align 4, !dbg !210
  call void @writer_acquire(i32 noundef %7), !dbg !211
  %8 = load i32, ptr %3, align 4, !dbg !212
  call void @writer_cs(i32 noundef %8), !dbg !213
  %9 = load i32, ptr %3, align 4, !dbg !214
  call void @writer_release(i32 noundef %9), !dbg !215
  ret ptr null, !dbg !216
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !217 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !218, !DIExpression(), !219)
    #dbg_declare(ptr %3, !220, !DIExpression(), !221)
  %4 = load ptr, ptr %2, align 8, !dbg !222
  %5 = ptrtoint ptr %4 to i64, !dbg !223
  %6 = trunc i64 %5 to i32, !dbg !224
  store i32 %6, ptr %3, align 4, !dbg !221
  %7 = load i32, ptr %3, align 4, !dbg !225
  call void @reader_acquire(i32 noundef %7), !dbg !226
  %8 = load i32, ptr %3, align 4, !dbg !227
  call void @reader_cs(i32 noundef %8), !dbg !228
  %9 = load i32, ptr %3, align 4, !dbg !229
  call void @reader_release(i32 noundef %9), !dbg !230
  ret ptr null, !dbg !231
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !232 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !233, !DIExpression(), !234)
  br label %4, !dbg !235

4:                                                ; preds = %1
  br label %5, !dbg !236

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !238
  br label %7, !dbg !238

7:                                                ; preds = %5
  br label %8, !dbg !240

8:                                                ; preds = %7
  br label %9, !dbg !238

9:                                                ; preds = %8
  br label %10, !dbg !236

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !242, !DIExpression(), !244)
  %11 = call i32 @seqcount_wbegin(ptr noundef @g_seq_cnt), !dbg !245
  store i32 %11, ptr %3, align 4, !dbg !244
  %12 = load i32, ptr @g_cs_x, align 4, !dbg !246
  %13 = add i32 %12, 1, !dbg !246
  store i32 %13, ptr @g_cs_x, align 4, !dbg !246
  %14 = load i32, ptr @g_cs_y, align 4, !dbg !247
  %15 = add i32 %14, 1, !dbg !247
  store i32 %15, ptr @g_cs_y, align 4, !dbg !247
  %16 = load i32, ptr %3, align 4, !dbg !248
  call void @seqcount_wend(ptr noundef @g_seq_cnt, i32 noundef %16), !dbg !249
  ret void, !dbg !250
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqcount_wbegin(ptr noundef %0) #0 !dbg !251 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !255, !DIExpression(), !256)
    #dbg_declare(ptr %3, !257, !DIExpression(), !258)
  %4 = load ptr, ptr %2, align 8, !dbg !259
  %5 = call i32 @vatomic32_read_rlx(ptr noundef %4), !dbg !260
  store i32 %5, ptr %3, align 4, !dbg !258
  %6 = load ptr, ptr %2, align 8, !dbg !261
  %7 = load i32, ptr %3, align 4, !dbg !262
  %8 = add i32 %7, 1, !dbg !263
  call void @vatomic32_write_rlx(ptr noundef %6, i32 noundef %8), !dbg !264
  call void @vatomic_fence_rel(), !dbg !265
  %9 = load i32, ptr %3, align 4, !dbg !266
  ret i32 %9, !dbg !267
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqcount_wend(ptr noundef %0, i32 noundef %1) #0 !dbg !268 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !271, !DIExpression(), !272)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !273, !DIExpression(), !274)
  %5 = load ptr, ptr %3, align 8, !dbg !275
  %6 = load i32, ptr %4, align 4, !dbg !276
  %7 = add i32 %6, 2, !dbg !277
  call void @vatomic32_write_rel(ptr noundef %5, i32 noundef %7), !dbg !278
  ret void, !dbg !279
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !280 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
    #dbg_declare(ptr %3, !283, !DIExpression(), !284)
  store i32 0, ptr %3, align 4, !dbg !284
    #dbg_declare(ptr %4, !285, !DIExpression(), !286)
  store i32 0, ptr %4, align 4, !dbg !286
    #dbg_declare(ptr %5, !287, !DIExpression(), !288)
  store i32 0, ptr %5, align 4, !dbg !288
  br label %7, !dbg !289

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !290, !DIExpression(), !294)
  call void @verification_loop_begin(), !dbg !294
  br label %8, !dbg !294

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !295
  %9 = call i32 @seqcount_rbegin(ptr noundef @g_seq_cnt), !dbg !298
  store i32 %9, ptr %5, align 4, !dbg !300
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !301
  store i32 %10, ptr %3, align 4, !dbg !302
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !303
  store i32 %11, ptr %4, align 4, !dbg !304
  br label %12, !dbg !305

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !306
  %14 = call i1 @seqcount_rend(ptr noundef @g_seq_cnt, i32 noundef %13), !dbg !306
  %15 = xor i1 %14, true, !dbg !306
  %16 = zext i1 %15 to i8, !dbg !306
  store i8 %16, ptr %6, align 1, !dbg !306
  %17 = load i8, ptr %6, align 1, !dbg !306
  %18 = trunc i8 %17 to i1, !dbg !306
  %19 = xor i1 %18, true, !dbg !306
  %20 = zext i1 %19 to i32, !dbg !306
  call void @verification_spin_end(i32 noundef %20), !dbg !306
  %21 = load i8, ptr %6, align 1, !dbg !306
  %22 = trunc i8 %21 to i1, !dbg !306
  br i1 %22, label %8, label %23, !dbg !305, !llvm.loop !307

23:                                               ; preds = %12
  br label %24, !dbg !306

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !308
  %26 = load i32, ptr %4, align 4, !dbg !308
  %27 = icmp eq i32 %25, %26, !dbg !308
  br i1 %27, label %28, label %29, !dbg !311

28:                                               ; preds = %24
  br label %30, !dbg !311

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 38, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !308
  unreachable, !dbg !308

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !312
  %32 = lshr i32 %31, 1, !dbg !312
  %33 = load i32, ptr %3, align 4, !dbg !312
  %34 = icmp eq i32 %32, %33, !dbg !312
  br i1 %34, label %35, label %36, !dbg !315

35:                                               ; preds = %30
  br label %37, !dbg !315

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 39, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !312
  unreachable, !dbg !312

37:                                               ; preds = %35
  br label %38, !dbg !316

38:                                               ; preds = %37
  br label %39, !dbg !317

39:                                               ; preds = %38
  %40 = load i32, ptr %3, align 4, !dbg !319
  br label %41, !dbg !319

41:                                               ; preds = %39
  %42 = load i32, ptr %4, align 4, !dbg !321
  br label %43, !dbg !321

43:                                               ; preds = %41
  %44 = load i32, ptr %2, align 4, !dbg !323
  br label %45, !dbg !323

45:                                               ; preds = %43
  br label %46, !dbg !325

46:                                               ; preds = %45
  br label %47, !dbg !323

47:                                               ; preds = %46
  br label %48, !dbg !321

48:                                               ; preds = %47
  br label %49, !dbg !319

49:                                               ; preds = %48
  br label %50, !dbg !317

50:                                               ; preds = %49
  ret void, !dbg !327
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !328 {
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !330 {
  ret void, !dbg !331
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqcount_rbegin(ptr noundef %0) #0 !dbg !332 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !333, !DIExpression(), !334)
    #dbg_declare(ptr %3, !335, !DIExpression(), !336)
  %4 = load ptr, ptr %2, align 8, !dbg !337
  %5 = call i32 @vatomic32_read_acq(ptr noundef %4), !dbg !338
  %6 = and i32 %5, -2, !dbg !339
  store i32 %6, ptr %3, align 4, !dbg !336
  %7 = load i32, ptr %3, align 4, !dbg !340
  ret i32 %7, !dbg !341
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqcount_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !342 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !345, !DIExpression(), !346)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !347, !DIExpression(), !348)
  call void @vatomic_fence_acq(), !dbg !349
  %5 = load ptr, ptr %3, align 8, !dbg !350
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !351
  %7 = load i32, ptr %4, align 4, !dbg !352
  %8 = icmp eq i32 %6, %7, !dbg !353
  ret i1 %8, !dbg !354
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !355 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !358, !DIExpression(), !359)
  ret void, !dbg !360
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

declare void @__VERIFIER_loop_bound(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !361 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !366, !DIExpression(), !367)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !368, !srcloc !369
    #dbg_declare(ptr %3, !370, !DIExpression(), !371)
  %5 = load ptr, ptr %2, align 8, !dbg !372
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !373
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !374
  store i32 %7, ptr %4, align 4, !dbg !374
  %8 = load i32, ptr %4, align 4, !dbg !374
  store i32 %8, ptr %3, align 4, !dbg !371
  call void asm sideeffect "", "~{memory}"() #4, !dbg !375, !srcloc !376
  %9 = load i32, ptr %3, align 4, !dbg !377
  ret i32 %9, !dbg !378
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !379 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !382, !DIExpression(), !383)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !384, !DIExpression(), !385)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !386, !srcloc !387
  %6 = load ptr, ptr %3, align 8, !dbg !388
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !389
  %8 = load i32, ptr %4, align 4, !dbg !390
  store i32 %8, ptr %5, align 4, !dbg !391
  %9 = load i32, ptr %5, align 4, !dbg !391
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !391
  call void asm sideeffect "", "~{memory}"() #4, !dbg !392, !srcloc !393
  ret void, !dbg !394
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !395 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !396, !srcloc !397
  fence release, !dbg !398
  call void asm sideeffect "", "~{memory}"() #4, !dbg !399, !srcloc !400
  ret void, !dbg !401
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !402 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !403, !DIExpression(), !404)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !405, !DIExpression(), !406)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !407, !srcloc !408
  %6 = load ptr, ptr %3, align 8, !dbg !409
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !410
  %8 = load i32, ptr %4, align 4, !dbg !411
  store i32 %8, ptr %5, align 4, !dbg !412
  %9 = load i32, ptr %5, align 4, !dbg !412
  store atomic i32 %9, ptr %7 release, align 4, !dbg !412
  call void asm sideeffect "", "~{memory}"() #4, !dbg !413, !srcloc !414
  ret void, !dbg !415
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !416 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !417, !DIExpression(), !418)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !419, !srcloc !420
    #dbg_declare(ptr %3, !421, !DIExpression(), !422)
  %5 = load ptr, ptr %2, align 8, !dbg !423
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !424
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !425
  store i32 %7, ptr %4, align 4, !dbg !425
  %8 = load i32, ptr %4, align 4, !dbg !425
  store i32 %8, ptr %3, align 4, !dbg !422
  call void asm sideeffect "", "~{memory}"() #4, !dbg !426, !srcloc !427
  %9 = load i32, ptr %3, align 4, !dbg !428
  ret i32 %9, !dbg !429
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !430 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !431, !srcloc !432
  fence acquire, !dbg !433
  call void asm sideeffect "", "~{memory}"() #4, !dbg !434, !srcloc !435
  ret void, !dbg !436
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!52, !53, !54, !55, !56, !57, !58}
!llvm.ident = !{!59}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_seq_cnt", scope: !2, file: !20, line: 11, type: !45, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqcount.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "3e0306502095a4c9313b7430af0ca317")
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
!17 = !{!18, !25, !30, !36, !0, !41, !43}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 38, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/spinlock/seqcount.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "3e0306502095a4c9313b7430af0ca317")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 56, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 38, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 312, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 39)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 38, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 208, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 26)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !20, line: 39, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 112, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 14)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 12, type: !6, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 12, type: !6, isLocal: false, isDefinition: true)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !46, line: 28, baseType: !47)
!46 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqcount.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "027a2fa2e7c02d9f480808800393fa53")
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !48, line: 35, baseType: !49)
!48 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !48, line: 33, size: 32, align: 32, elements: !50)
!50 = !{!51}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !49, file: !48, line: 34, baseType: !6, size: 32)
!52 = !{i32 7, !"Dwarf Version", i32 5}
!53 = !{i32 2, !"Debug Info Version", i32 3}
!54 = !{i32 1, !"wchar_size", i32 4}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"PIE Level", i32 2}
!57 = !{i32 7, !"uwtable", i32 2}
!58 = !{i32 7, !"frame-pointer", i32 1}
!59 = !{!"Debian clang version 19.1.7 (3+b1)"}
!60 = distinct !DISubprogram(name: "init", scope: !61, file: !61, line: 51, type: !62, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!61 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !DILocation(line: 53, column: 1, scope: !60)
!65 = distinct !DISubprogram(name: "post", scope: !61, file: !61, line: 60, type: !62, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DILocation(line: 62, column: 1, scope: !65)
!67 = distinct !DISubprogram(name: "fini", scope: !61, file: !61, line: 69, type: !62, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!68 = !DILocation(line: 71, column: 1, scope: !67)
!69 = distinct !DISubprogram(name: "check", scope: !61, file: !61, line: 78, type: !62, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 80, column: 1, scope: !69)
!71 = distinct !DISubprogram(name: "writer_acquire", scope: !61, file: !61, line: 82, type: !72, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!72 = !DISubroutineType(types: !73)
!73 = !{null, !6}
!74 = !{}
!75 = !DILocalVariable(name: "tid", arg: 1, scope: !71, file: !61, line: 82, type: !6)
!76 = !DILocation(line: 82, column: 26, scope: !71)
!77 = !DILocation(line: 84, column: 5, scope: !71)
!78 = !DILocation(line: 84, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !71, file: !61, line: 84, column: 5)
!80 = !DILocation(line: 84, column: 5, scope: !81)
!81 = distinct !DILexicalBlock(scope: !79, file: !61, line: 84, column: 5)
!82 = !DILocation(line: 84, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !81, file: !61, line: 84, column: 5)
!84 = !DILocation(line: 85, column: 1, scope: !71)
!85 = distinct !DISubprogram(name: "writer_release", scope: !61, file: !61, line: 87, type: !72, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!86 = !DILocalVariable(name: "tid", arg: 1, scope: !85, file: !61, line: 87, type: !6)
!87 = !DILocation(line: 87, column: 26, scope: !85)
!88 = !DILocation(line: 89, column: 5, scope: !85)
!89 = !DILocation(line: 89, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !85, file: !61, line: 89, column: 5)
!91 = !DILocation(line: 89, column: 5, scope: !92)
!92 = distinct !DILexicalBlock(scope: !90, file: !61, line: 89, column: 5)
!93 = !DILocation(line: 89, column: 5, scope: !94)
!94 = distinct !DILexicalBlock(scope: !92, file: !61, line: 89, column: 5)
!95 = !DILocation(line: 90, column: 1, scope: !85)
!96 = distinct !DISubprogram(name: "reader_acquire", scope: !61, file: !61, line: 92, type: !72, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!97 = !DILocalVariable(name: "tid", arg: 1, scope: !96, file: !61, line: 92, type: !6)
!98 = !DILocation(line: 92, column: 26, scope: !96)
!99 = !DILocation(line: 94, column: 5, scope: !96)
!100 = !DILocation(line: 94, column: 5, scope: !101)
!101 = distinct !DILexicalBlock(scope: !96, file: !61, line: 94, column: 5)
!102 = !DILocation(line: 94, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !101, file: !61, line: 94, column: 5)
!104 = !DILocation(line: 94, column: 5, scope: !105)
!105 = distinct !DILexicalBlock(scope: !103, file: !61, line: 94, column: 5)
!106 = !DILocation(line: 95, column: 1, scope: !96)
!107 = distinct !DISubprogram(name: "reader_release", scope: !61, file: !61, line: 97, type: !72, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!108 = !DILocalVariable(name: "tid", arg: 1, scope: !107, file: !61, line: 97, type: !6)
!109 = !DILocation(line: 97, column: 26, scope: !107)
!110 = !DILocation(line: 99, column: 5, scope: !107)
!111 = !DILocation(line: 99, column: 5, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !61, line: 99, column: 5)
!113 = !DILocation(line: 99, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !112, file: !61, line: 99, column: 5)
!115 = !DILocation(line: 99, column: 5, scope: !116)
!116 = distinct !DILexicalBlock(scope: !114, file: !61, line: 99, column: 5)
!117 = !DILocation(line: 100, column: 1, scope: !107)
!118 = distinct !DISubprogram(name: "main", scope: !61, file: !61, line: 155, type: !119, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!119 = !DISubroutineType(types: !120)
!120 = !{!121}
!121 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!122 = !DILocalVariable(name: "t", scope: !118, file: !61, line: 157, type: !123)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !124, size: 192, elements: !126)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !125, line: 27, baseType: !16)
!125 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!126 = !{!127}
!127 = !DISubrange(count: 3)
!128 = !DILocation(line: 157, column: 15, scope: !118)
!129 = !DILocation(line: 164, column: 5, scope: !118)
!130 = !DILocation(line: 166, column: 5, scope: !118)
!131 = !DILocalVariable(name: "i", scope: !132, file: !61, line: 167, type: !13)
!132 = distinct !DILexicalBlock(scope: !118, file: !61, line: 167, column: 5)
!133 = !DILocation(line: 167, column: 21, scope: !132)
!134 = !DILocation(line: 167, column: 10, scope: !132)
!135 = !DILocation(line: 167, column: 28, scope: !136)
!136 = distinct !DILexicalBlock(scope: !132, file: !61, line: 167, column: 5)
!137 = !DILocation(line: 167, column: 30, scope: !136)
!138 = !DILocation(line: 167, column: 5, scope: !132)
!139 = !DILocation(line: 168, column: 33, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !61, line: 167, column: 47)
!141 = !DILocation(line: 168, column: 31, scope: !140)
!142 = !DILocation(line: 168, column: 56, scope: !140)
!143 = !DILocation(line: 168, column: 48, scope: !140)
!144 = !DILocation(line: 168, column: 15, scope: !140)
!145 = !DILocation(line: 169, column: 5, scope: !140)
!146 = !DILocation(line: 167, column: 43, scope: !136)
!147 = !DILocation(line: 167, column: 5, scope: !136)
!148 = distinct !{!148, !138, !149, !150}
!149 = !DILocation(line: 169, column: 5, scope: !132)
!150 = !{!"llvm.loop.mustprogress"}
!151 = !DILocation(line: 171, column: 5, scope: !118)
!152 = !DILocalVariable(name: "i", scope: !153, file: !61, line: 172, type: !13)
!153 = distinct !DILexicalBlock(scope: !118, file: !61, line: 172, column: 5)
!154 = !DILocation(line: 172, column: 21, scope: !153)
!155 = !DILocation(line: 172, column: 10, scope: !153)
!156 = !DILocation(line: 172, column: 35, scope: !157)
!157 = distinct !DILexicalBlock(scope: !153, file: !61, line: 172, column: 5)
!158 = !DILocation(line: 172, column: 37, scope: !157)
!159 = !DILocation(line: 172, column: 5, scope: !153)
!160 = !DILocation(line: 173, column: 33, scope: !161)
!161 = distinct !DILexicalBlock(scope: !157, file: !61, line: 172, column: 54)
!162 = !DILocation(line: 173, column: 31, scope: !161)
!163 = !DILocation(line: 173, column: 56, scope: !161)
!164 = !DILocation(line: 173, column: 48, scope: !161)
!165 = !DILocation(line: 173, column: 15, scope: !161)
!166 = !DILocation(line: 174, column: 5, scope: !161)
!167 = !DILocation(line: 172, column: 50, scope: !157)
!168 = !DILocation(line: 172, column: 5, scope: !157)
!169 = distinct !{!169, !159, !170, !150}
!170 = !DILocation(line: 174, column: 5, scope: !153)
!171 = !DILocation(line: 176, column: 5, scope: !118)
!172 = !DILocation(line: 178, column: 5, scope: !118)
!173 = !DILocalVariable(name: "i", scope: !174, file: !61, line: 179, type: !13)
!174 = distinct !DILexicalBlock(scope: !118, file: !61, line: 179, column: 5)
!175 = !DILocation(line: 179, column: 21, scope: !174)
!176 = !DILocation(line: 179, column: 10, scope: !174)
!177 = !DILocation(line: 179, column: 28, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !61, line: 179, column: 5)
!179 = !DILocation(line: 179, column: 30, scope: !178)
!180 = !DILocation(line: 179, column: 5, scope: !174)
!181 = !DILocation(line: 180, column: 30, scope: !182)
!182 = distinct !DILexicalBlock(scope: !178, file: !61, line: 179, column: 47)
!183 = !DILocation(line: 180, column: 28, scope: !182)
!184 = !DILocation(line: 180, column: 15, scope: !182)
!185 = !DILocation(line: 181, column: 5, scope: !182)
!186 = !DILocation(line: 179, column: 43, scope: !178)
!187 = !DILocation(line: 179, column: 5, scope: !178)
!188 = distinct !{!188, !180, !189, !150}
!189 = !DILocation(line: 181, column: 5, scope: !174)
!190 = !DILocation(line: 188, column: 5, scope: !118)
!191 = !DILocation(line: 189, column: 5, scope: !118)
!192 = !DILocation(line: 191, column: 5, scope: !118)
!193 = distinct !DISubprogram(name: "verification_loop_bound", scope: !194, file: !194, line: 79, type: !72, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!194 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!195 = !DILocalVariable(name: "bound", arg: 1, scope: !193, file: !194, line: 79, type: !6)
!196 = !DILocation(line: 79, column: 35, scope: !193)
!197 = !DILocation(line: 81, column: 27, scope: !193)
!198 = !DILocation(line: 81, column: 5, scope: !193)
!199 = !DILocation(line: 82, column: 1, scope: !193)
!200 = distinct !DISubprogram(name: "writer", scope: !61, file: !61, line: 134, type: !201, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!201 = !DISubroutineType(types: !202)
!202 = !{!5, !5}
!203 = !DILocalVariable(name: "arg", arg: 1, scope: !200, file: !61, line: 134, type: !5)
!204 = !DILocation(line: 134, column: 14, scope: !200)
!205 = !DILocalVariable(name: "tid", scope: !200, file: !61, line: 136, type: !6)
!206 = !DILocation(line: 136, column: 15, scope: !200)
!207 = !DILocation(line: 136, column: 44, scope: !200)
!208 = !DILocation(line: 136, column: 32, scope: !200)
!209 = !DILocation(line: 136, column: 21, scope: !200)
!210 = !DILocation(line: 137, column: 20, scope: !200)
!211 = !DILocation(line: 137, column: 5, scope: !200)
!212 = !DILocation(line: 138, column: 15, scope: !200)
!213 = !DILocation(line: 138, column: 5, scope: !200)
!214 = !DILocation(line: 139, column: 20, scope: !200)
!215 = !DILocation(line: 139, column: 5, scope: !200)
!216 = !DILocation(line: 140, column: 5, scope: !200)
!217 = distinct !DISubprogram(name: "reader", scope: !61, file: !61, line: 144, type: !201, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!218 = !DILocalVariable(name: "arg", arg: 1, scope: !217, file: !61, line: 144, type: !5)
!219 = !DILocation(line: 144, column: 14, scope: !217)
!220 = !DILocalVariable(name: "tid", scope: !217, file: !61, line: 146, type: !6)
!221 = !DILocation(line: 146, column: 15, scope: !217)
!222 = !DILocation(line: 146, column: 44, scope: !217)
!223 = !DILocation(line: 146, column: 32, scope: !217)
!224 = !DILocation(line: 146, column: 21, scope: !217)
!225 = !DILocation(line: 147, column: 20, scope: !217)
!226 = !DILocation(line: 147, column: 5, scope: !217)
!227 = !DILocation(line: 148, column: 15, scope: !217)
!228 = !DILocation(line: 148, column: 5, scope: !217)
!229 = !DILocation(line: 149, column: 20, scope: !217)
!230 = !DILocation(line: 149, column: 5, scope: !217)
!231 = !DILocation(line: 151, column: 5, scope: !217)
!232 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 15, type: !72, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!233 = !DILocalVariable(name: "tid", arg: 1, scope: !232, file: !20, line: 15, type: !6)
!234 = !DILocation(line: 15, column: 21, scope: !232)
!235 = !DILocation(line: 17, column: 5, scope: !232)
!236 = !DILocation(line: 17, column: 5, scope: !237)
!237 = distinct !DILexicalBlock(scope: !232, file: !20, line: 17, column: 5)
!238 = !DILocation(line: 17, column: 5, scope: !239)
!239 = distinct !DILexicalBlock(scope: !237, file: !20, line: 17, column: 5)
!240 = !DILocation(line: 17, column: 5, scope: !241)
!241 = distinct !DILexicalBlock(scope: !239, file: !20, line: 17, column: 5)
!242 = !DILocalVariable(name: "s", scope: !232, file: !20, line: 18, type: !243)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !46, line: 29, baseType: !6)
!244 = !DILocation(line: 18, column: 16, scope: !232)
!245 = !DILocation(line: 18, column: 20, scope: !232)
!246 = !DILocation(line: 19, column: 11, scope: !232)
!247 = !DILocation(line: 20, column: 11, scope: !232)
!248 = !DILocation(line: 21, column: 31, scope: !232)
!249 = !DILocation(line: 21, column: 5, scope: !232)
!250 = !DILocation(line: 22, column: 1, scope: !232)
!251 = distinct !DISubprogram(name: "seqcount_wbegin", scope: !46, file: !46, line: 61, type: !252, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!252 = !DISubroutineType(types: !253)
!253 = !{!243, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!255 = !DILocalVariable(name: "sc", arg: 1, scope: !251, file: !46, line: 61, type: !254)
!256 = !DILocation(line: 61, column: 29, scope: !251)
!257 = !DILocalVariable(name: "s", scope: !251, file: !46, line: 63, type: !243)
!258 = !DILocation(line: 63, column: 16, scope: !251)
!259 = !DILocation(line: 63, column: 39, scope: !251)
!260 = !DILocation(line: 63, column: 20, scope: !251)
!261 = !DILocation(line: 64, column: 25, scope: !251)
!262 = !DILocation(line: 64, column: 29, scope: !251)
!263 = !DILocation(line: 64, column: 31, scope: !251)
!264 = !DILocation(line: 64, column: 5, scope: !251)
!265 = !DILocation(line: 65, column: 5, scope: !251)
!266 = !DILocation(line: 66, column: 12, scope: !251)
!267 = !DILocation(line: 66, column: 5, scope: !251)
!268 = distinct !DISubprogram(name: "seqcount_wend", scope: !46, file: !46, line: 75, type: !269, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!269 = !DISubroutineType(types: !270)
!270 = !{null, !254, !243}
!271 = !DILocalVariable(name: "sc", arg: 1, scope: !268, file: !46, line: 75, type: !254)
!272 = !DILocation(line: 75, column: 27, scope: !268)
!273 = !DILocalVariable(name: "s", arg: 2, scope: !268, file: !46, line: 75, type: !243)
!274 = !DILocation(line: 75, column: 42, scope: !268)
!275 = !DILocation(line: 77, column: 25, scope: !268)
!276 = !DILocation(line: 77, column: 29, scope: !268)
!277 = !DILocation(line: 77, column: 31, scope: !268)
!278 = !DILocation(line: 77, column: 5, scope: !268)
!279 = !DILocation(line: 78, column: 1, scope: !268)
!280 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 25, type: !72, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!281 = !DILocalVariable(name: "tid", arg: 1, scope: !280, file: !20, line: 25, type: !6)
!282 = !DILocation(line: 25, column: 21, scope: !280)
!283 = !DILocalVariable(name: "a", scope: !280, file: !20, line: 27, type: !6)
!284 = !DILocation(line: 27, column: 15, scope: !280)
!285 = !DILocalVariable(name: "b", scope: !280, file: !20, line: 28, type: !6)
!286 = !DILocation(line: 28, column: 15, scope: !280)
!287 = !DILocalVariable(name: "s", scope: !280, file: !20, line: 29, type: !243)
!288 = !DILocation(line: 29, column: 16, scope: !280)
!289 = !DILocation(line: 31, column: 5, scope: !280)
!290 = !DILocalVariable(name: "__tmp", scope: !291, file: !20, line: 31, type: !292)
!291 = distinct !DILexicalBlock(scope: !280, file: !20, line: 31, column: 5)
!292 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !293)
!293 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!294 = !DILocation(line: 31, column: 5, scope: !291)
!295 = !DILocation(line: 31, column: 5, scope: !296)
!296 = distinct !DILexicalBlock(scope: !297, file: !20, line: 31, column: 5)
!297 = distinct !DILexicalBlock(scope: !291, file: !20, line: 31, column: 5)
!298 = !DILocation(line: 32, column: 13, scope: !299)
!299 = distinct !DILexicalBlock(scope: !297, file: !20, line: 31, column: 14)
!300 = !DILocation(line: 32, column: 11, scope: !299)
!301 = !DILocation(line: 33, column: 13, scope: !299)
!302 = !DILocation(line: 33, column: 11, scope: !299)
!303 = !DILocation(line: 34, column: 13, scope: !299)
!304 = !DILocation(line: 34, column: 11, scope: !299)
!305 = !DILocation(line: 36, column: 5, scope: !297)
!306 = !DILocation(line: 36, column: 5, scope: !291)
!307 = distinct !{!307, !294, !306, !150}
!308 = !DILocation(line: 38, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !310, file: !20, line: 38, column: 5)
!310 = distinct !DILexicalBlock(scope: !280, file: !20, line: 38, column: 5)
!311 = !DILocation(line: 38, column: 5, scope: !310)
!312 = !DILocation(line: 39, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !314, file: !20, line: 39, column: 5)
!314 = distinct !DILexicalBlock(scope: !280, file: !20, line: 39, column: 5)
!315 = !DILocation(line: 39, column: 5, scope: !314)
!316 = !DILocation(line: 41, column: 5, scope: !280)
!317 = !DILocation(line: 41, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !280, file: !20, line: 41, column: 5)
!319 = !DILocation(line: 41, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !318, file: !20, line: 41, column: 5)
!321 = !DILocation(line: 41, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !320, file: !20, line: 41, column: 5)
!323 = !DILocation(line: 41, column: 5, scope: !324)
!324 = distinct !DILexicalBlock(scope: !322, file: !20, line: 41, column: 5)
!325 = !DILocation(line: 41, column: 5, scope: !326)
!326 = distinct !DILexicalBlock(scope: !324, file: !20, line: 41, column: 5)
!327 = !DILocation(line: 42, column: 1, scope: !280)
!328 = distinct !DISubprogram(name: "verification_loop_begin", scope: !194, file: !194, line: 28, type: !62, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!329 = !DILocation(line: 31, column: 1, scope: !328)
!330 = distinct !DISubprogram(name: "verification_spin_start", scope: !194, file: !194, line: 33, type: !62, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!331 = !DILocation(line: 36, column: 1, scope: !330)
!332 = distinct !DISubprogram(name: "seqcount_rbegin", scope: !46, file: !46, line: 88, type: !252, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!333 = !DILocalVariable(name: "sc", arg: 1, scope: !332, file: !46, line: 88, type: !254)
!334 = !DILocation(line: 88, column: 29, scope: !332)
!335 = !DILocalVariable(name: "s", scope: !332, file: !46, line: 90, type: !243)
!336 = !DILocation(line: 90, column: 16, scope: !332)
!337 = !DILocation(line: 90, column: 39, scope: !332)
!338 = !DILocation(line: 90, column: 20, scope: !332)
!339 = !DILocation(line: 90, column: 43, scope: !332)
!340 = !DILocation(line: 91, column: 12, scope: !332)
!341 = !DILocation(line: 91, column: 5, scope: !332)
!342 = distinct !DISubprogram(name: "seqcount_rend", scope: !46, file: !46, line: 103, type: !343, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!343 = !DISubroutineType(types: !344)
!344 = !{!292, !254, !243}
!345 = !DILocalVariable(name: "sc", arg: 1, scope: !342, file: !46, line: 103, type: !254)
!346 = !DILocation(line: 103, column: 27, scope: !342)
!347 = !DILocalVariable(name: "s", arg: 2, scope: !342, file: !46, line: 103, type: !243)
!348 = !DILocation(line: 103, column: 42, scope: !342)
!349 = !DILocation(line: 105, column: 5, scope: !342)
!350 = !DILocation(line: 106, column: 31, scope: !342)
!351 = !DILocation(line: 106, column: 12, scope: !342)
!352 = !DILocation(line: 106, column: 38, scope: !342)
!353 = !DILocation(line: 106, column: 35, scope: !342)
!354 = !DILocation(line: 106, column: 5, scope: !342)
!355 = distinct !DISubprogram(name: "verification_spin_end", scope: !194, file: !194, line: 38, type: !356, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !121}
!358 = !DILocalVariable(name: "v", arg: 1, scope: !355, file: !194, line: 38, type: !121)
!359 = !DILocation(line: 38, column: 27, scope: !355)
!360 = !DILocation(line: 41, column: 1, scope: !355)
!361 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !362, file: !362, line: 201, type: !363, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!362 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!363 = !DISubroutineType(types: !364)
!364 = !{!6, !365}
!365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!366 = !DILocalVariable(name: "a", arg: 1, scope: !361, file: !362, line: 201, type: !365)
!367 = !DILocation(line: 201, column: 33, scope: !361)
!368 = !DILocation(line: 203, column: 5, scope: !361)
!369 = !{i64 2147941713}
!370 = !DILocalVariable(name: "tmp", scope: !361, file: !362, line: 204, type: !6)
!371 = !DILocation(line: 204, column: 15, scope: !361)
!372 = !DILocation(line: 205, column: 10, scope: !361)
!373 = !DILocation(line: 205, column: 13, scope: !361)
!374 = !DILocation(line: 204, column: 32, scope: !361)
!375 = !DILocation(line: 206, column: 5, scope: !361)
!376 = !{i64 2147941759}
!377 = !DILocation(line: 207, column: 12, scope: !361)
!378 = !DILocation(line: 207, column: 5, scope: !361)
!379 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !362, file: !362, line: 459, type: !380, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!380 = !DISubroutineType(types: !381)
!381 = !{null, !365, !6}
!382 = !DILocalVariable(name: "a", arg: 1, scope: !379, file: !362, line: 459, type: !365)
!383 = !DILocation(line: 459, column: 34, scope: !379)
!384 = !DILocalVariable(name: "v", arg: 2, scope: !379, file: !362, line: 459, type: !6)
!385 = !DILocation(line: 459, column: 47, scope: !379)
!386 = !DILocation(line: 461, column: 5, scope: !379)
!387 = !{i64 2147943225}
!388 = !DILocation(line: 462, column: 23, scope: !379)
!389 = !DILocation(line: 462, column: 26, scope: !379)
!390 = !DILocation(line: 462, column: 30, scope: !379)
!391 = !DILocation(line: 462, column: 5, scope: !379)
!392 = !DILocation(line: 463, column: 5, scope: !379)
!393 = !{i64 2147943271}
!394 = !DILocation(line: 464, column: 1, scope: !379)
!395 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !362, file: !362, line: 49, type: !62, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!396 = !DILocation(line: 51, column: 5, scope: !395)
!397 = !{i64 2147940949}
!398 = !DILocation(line: 53, column: 5, scope: !395)
!399 = !DILocation(line: 55, column: 5, scope: !395)
!400 = !{i64 2147940995}
!401 = !DILocation(line: 56, column: 1, scope: !395)
!402 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !362, file: !362, line: 446, type: !380, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!403 = !DILocalVariable(name: "a", arg: 1, scope: !402, file: !362, line: 446, type: !365)
!404 = !DILocation(line: 446, column: 34, scope: !402)
!405 = !DILocalVariable(name: "v", arg: 2, scope: !402, file: !362, line: 446, type: !6)
!406 = !DILocation(line: 446, column: 47, scope: !402)
!407 = !DILocation(line: 448, column: 5, scope: !402)
!408 = !{i64 2147943141}
!409 = !DILocation(line: 449, column: 23, scope: !402)
!410 = !DILocation(line: 449, column: 26, scope: !402)
!411 = !DILocation(line: 449, column: 30, scope: !402)
!412 = !DILocation(line: 449, column: 5, scope: !402)
!413 = !DILocation(line: 450, column: 5, scope: !402)
!414 = !{i64 2147943187}
!415 = !DILocation(line: 451, column: 1, scope: !402)
!416 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !362, file: !362, line: 186, type: !363, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!417 = !DILocalVariable(name: "a", arg: 1, scope: !416, file: !362, line: 186, type: !365)
!418 = !DILocation(line: 186, column: 33, scope: !416)
!419 = !DILocation(line: 188, column: 5, scope: !416)
!420 = !{i64 2147941629}
!421 = !DILocalVariable(name: "tmp", scope: !416, file: !362, line: 189, type: !6)
!422 = !DILocation(line: 189, column: 15, scope: !416)
!423 = !DILocation(line: 190, column: 10, scope: !416)
!424 = !DILocation(line: 190, column: 13, scope: !416)
!425 = !DILocation(line: 189, column: 32, scope: !416)
!426 = !DILocation(line: 191, column: 5, scope: !416)
!427 = !{i64 2147941675}
!428 = !DILocation(line: 192, column: 12, scope: !416)
!429 = !DILocation(line: 192, column: 5, scope: !416)
!430 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !362, file: !362, line: 34, type: !62, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!431 = !DILocation(line: 36, column: 5, scope: !430)
!432 = !{i64 2147940865}
!433 = !DILocation(line: 38, column: 5, scope: !430)
!434 = !DILocation(line: 40, column: 5, scope: !430)
!435 = !{i64 2147940911}
!436 = !DILocation(line: 41, column: 1, scope: !430)
