; ModuleID = '/opt/libvsync/test/spinlock/seqcount.c'
source_filename = "/opt/libvsync/test/spinlock/seqcount.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }

@g_seq_cnt = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !40
@g_cs_y = dso_local global i32 0, align 4, !dbg !42
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [39 x i8] c"/opt/libvsync/test/spinlock/seqcount.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [14 x i8] c"(s >> 1) == a\00", align 1, !dbg !35

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !59 {
  ret void, !dbg !63
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !64 {
  ret void, !dbg !65
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !66 {
  ret void, !dbg !67
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !68 {
  ret void, !dbg !69
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !70 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !74, !DIExpression(), !75)
  br label %3, !dbg !76

3:                                                ; preds = %1
  br label %4, !dbg !77

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !79
  br label %6, !dbg !79

6:                                                ; preds = %4
  br label %7, !dbg !81

7:                                                ; preds = %6
  br label %8, !dbg !79

8:                                                ; preds = %7
  br label %9, !dbg !77

9:                                                ; preds = %8
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !84 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !85, !DIExpression(), !86)
  br label %3, !dbg !87

3:                                                ; preds = %1
  br label %4, !dbg !88

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !90
  br label %6, !dbg !90

6:                                                ; preds = %4
  br label %7, !dbg !92

7:                                                ; preds = %6
  br label %8, !dbg !90

8:                                                ; preds = %7
  br label %9, !dbg !88

9:                                                ; preds = %8
  ret void, !dbg !94
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !95 {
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
  ret void, !dbg !105
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !106 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !107, !DIExpression(), !108)
  br label %3, !dbg !109

3:                                                ; preds = %1
  br label %4, !dbg !110

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !112
  br label %6, !dbg !112

6:                                                ; preds = %4
  br label %7, !dbg !114

7:                                                ; preds = %6
  br label %8, !dbg !112

8:                                                ; preds = %7
  br label %9, !dbg !110

9:                                                ; preds = %8
  ret void, !dbg !116
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !117 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !121, !DIExpression(), !128)
  call void @init(), !dbg !129
  call void @verification_loop_bound(i32 noundef 2), !dbg !130
    #dbg_declare(ptr %3, !131, !DIExpression(), !133)
  store i32 0, ptr %3, align 4, !dbg !133
  br label %6, !dbg !134

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !135
  %8 = icmp ult i32 %7, 1, !dbg !137
  br i1 %8, label %9, label %18, !dbg !138

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !139
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !141
  %12 = load i32, ptr %3, align 4, !dbg !142
  %13 = inttoptr i32 %12 to ptr, !dbg !143
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !144
  br label %15, !dbg !145

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !146
  %17 = add i32 %16, 1, !dbg !146
  store i32 %17, ptr %3, align 4, !dbg !146
  br label %6, !dbg !147, !llvm.loop !148

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 4), !dbg !151
    #dbg_declare(ptr %4, !152, !DIExpression(), !154)
  store i32 1, ptr %4, align 4, !dbg !154
  br label %19, !dbg !155

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !156
  %21 = icmp ult i32 %20, 3, !dbg !158
  br i1 %21, label %22, label %31, !dbg !159

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !160
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !162
  %25 = load i32, ptr %4, align 4, !dbg !163
  %26 = inttoptr i32 %25 to ptr, !dbg !164
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !165
  br label %28, !dbg !166

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !167
  %30 = add i32 %29, 1, !dbg !167
  store i32 %30, ptr %4, align 4, !dbg !167
  br label %19, !dbg !168, !llvm.loop !169

31:                                               ; preds = %19
  call void @post(), !dbg !171
  call void @verification_loop_bound(i32 noundef 4), !dbg !172
    #dbg_declare(ptr %5, !173, !DIExpression(), !175)
  store i32 0, ptr %5, align 4, !dbg !175
  br label %32, !dbg !176

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !177
  %34 = icmp ult i32 %33, 3, !dbg !179
  br i1 %34, label %35, label %43, !dbg !180

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !181
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !183
  %38 = load i32, ptr %37, align 4, !dbg !183
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !184
  br label %40, !dbg !185

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !186
  %42 = add i32 %41, 1, !dbg !186
  store i32 %42, ptr %5, align 4, !dbg !186
  br label %32, !dbg !187, !llvm.loop !188

43:                                               ; preds = %32
  call void @check(), !dbg !190
  call void @fini(), !dbg !191
  ret i32 0, !dbg !192
}

; Function Attrs: noinline nounwind optnone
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

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !200 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !203, !DIExpression(), !204)
    #dbg_declare(ptr %3, !205, !DIExpression(), !206)
  %4 = load ptr, ptr %2, align 4, !dbg !207
  %5 = ptrtoint ptr %4 to i32, !dbg !208
  store i32 %5, ptr %3, align 4, !dbg !206
  %6 = load i32, ptr %3, align 4, !dbg !209
  call void @writer_acquire(i32 noundef %6), !dbg !210
  %7 = load i32, ptr %3, align 4, !dbg !211
  call void @writer_cs(i32 noundef %7), !dbg !212
  %8 = load i32, ptr %3, align 4, !dbg !213
  call void @writer_release(i32 noundef %8), !dbg !214
  ret ptr null, !dbg !215
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !216 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
    #dbg_declare(ptr %3, !219, !DIExpression(), !220)
  %4 = load ptr, ptr %2, align 4, !dbg !221
  %5 = ptrtoint ptr %4 to i32, !dbg !222
  store i32 %5, ptr %3, align 4, !dbg !220
  %6 = load i32, ptr %3, align 4, !dbg !223
  call void @reader_acquire(i32 noundef %6), !dbg !224
  %7 = load i32, ptr %3, align 4, !dbg !225
  call void @reader_cs(i32 noundef %7), !dbg !226
  %8 = load i32, ptr %3, align 4, !dbg !227
  call void @reader_release(i32 noundef %8), !dbg !228
  ret ptr null, !dbg !229
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !230 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !231, !DIExpression(), !232)
  br label %4, !dbg !233

4:                                                ; preds = %1
  br label %5, !dbg !234

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !236
  br label %7, !dbg !236

7:                                                ; preds = %5
  br label %8, !dbg !238

8:                                                ; preds = %7
  br label %9, !dbg !236

9:                                                ; preds = %8
  br label %10, !dbg !234

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !240, !DIExpression(), !242)
  %11 = call i32 @seqcount_wbegin(ptr noundef @g_seq_cnt), !dbg !243
  store i32 %11, ptr %3, align 4, !dbg !242
  %12 = load i32, ptr @g_cs_x, align 4, !dbg !244
  %13 = add i32 %12, 1, !dbg !244
  store i32 %13, ptr @g_cs_x, align 4, !dbg !244
  %14 = load i32, ptr @g_cs_y, align 4, !dbg !245
  %15 = add i32 %14, 1, !dbg !245
  store i32 %15, ptr @g_cs_y, align 4, !dbg !245
  %16 = load i32, ptr %3, align 4, !dbg !246
  call void @seqcount_wend(ptr noundef @g_seq_cnt, i32 noundef %16), !dbg !247
  ret void, !dbg !248
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqcount_wbegin(ptr noundef %0) #0 !dbg !249 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !253, !DIExpression(), !254)
    #dbg_declare(ptr %3, !255, !DIExpression(), !256)
  %4 = load ptr, ptr %2, align 4, !dbg !257
  %5 = call i32 @vatomic32_read_rlx(ptr noundef %4), !dbg !258
  store i32 %5, ptr %3, align 4, !dbg !256
  %6 = load ptr, ptr %2, align 4, !dbg !259
  %7 = load i32, ptr %3, align 4, !dbg !260
  %8 = add i32 %7, 1, !dbg !261
  call void @vatomic32_write_rlx(ptr noundef %6, i32 noundef %8), !dbg !262
  call void @vatomic_fence_rel(), !dbg !263
  %9 = load i32, ptr %3, align 4, !dbg !264
  ret i32 %9, !dbg !265
}

; Function Attrs: noinline nounwind optnone
define internal void @seqcount_wend(ptr noundef %0, i32 noundef %1) #0 !dbg !266 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !269, !DIExpression(), !270)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !271, !DIExpression(), !272)
  %5 = load ptr, ptr %3, align 4, !dbg !273
  %6 = load i32, ptr %4, align 4, !dbg !274
  %7 = add i32 %6, 2, !dbg !275
  call void @vatomic32_write_rel(ptr noundef %5, i32 noundef %7), !dbg !276
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !278 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !279, !DIExpression(), !280)
    #dbg_declare(ptr %3, !281, !DIExpression(), !282)
  store i32 0, ptr %3, align 4, !dbg !282
    #dbg_declare(ptr %4, !283, !DIExpression(), !284)
  store i32 0, ptr %4, align 4, !dbg !284
    #dbg_declare(ptr %5, !285, !DIExpression(), !286)
  store i32 0, ptr %5, align 4, !dbg !286
  br label %7, !dbg !287

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !288, !DIExpression(), !292)
  call void @verification_loop_begin(), !dbg !292
  br label %8, !dbg !292

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !293
  %9 = call i32 @seqcount_rbegin(ptr noundef @g_seq_cnt), !dbg !296
  store i32 %9, ptr %5, align 4, !dbg !298
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !299
  store i32 %10, ptr %3, align 4, !dbg !300
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !301
  store i32 %11, ptr %4, align 4, !dbg !302
  br label %12, !dbg !303

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !304
  %14 = call zeroext i1 @seqcount_rend(ptr noundef @g_seq_cnt, i32 noundef %13), !dbg !304
  %15 = xor i1 %14, true, !dbg !304
  %16 = zext i1 %15 to i8, !dbg !304
  store i8 %16, ptr %6, align 1, !dbg !304
  %17 = load i8, ptr %6, align 1, !dbg !304
  %18 = trunc i8 %17 to i1, !dbg !304
  %19 = xor i1 %18, true, !dbg !304
  %20 = zext i1 %19 to i32, !dbg !304
  call void @verification_spin_end(i32 noundef %20), !dbg !304
  %21 = load i8, ptr %6, align 1, !dbg !304
  %22 = trunc i8 %21 to i1, !dbg !304
  br i1 %22, label %8, label %23, !dbg !303, !llvm.loop !305

23:                                               ; preds = %12
  br label %24, !dbg !304

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !306
  %26 = load i32, ptr %4, align 4, !dbg !306
  %27 = icmp eq i32 %25, %26, !dbg !306
  br i1 %27, label %28, label %29, !dbg !309

28:                                               ; preds = %24
  br label %30, !dbg !309

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 38, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !306
  unreachable, !dbg !306

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !310
  %32 = lshr i32 %31, 1, !dbg !310
  %33 = load i32, ptr %3, align 4, !dbg !310
  %34 = icmp eq i32 %32, %33, !dbg !310
  br i1 %34, label %35, label %36, !dbg !313

35:                                               ; preds = %30
  br label %37, !dbg !313

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 39, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !310
  unreachable, !dbg !310

37:                                               ; preds = %35
  br label %38, !dbg !314

38:                                               ; preds = %37
  br label %39, !dbg !315

39:                                               ; preds = %38
  %40 = load i32, ptr %3, align 4, !dbg !317
  br label %41, !dbg !317

41:                                               ; preds = %39
  %42 = load i32, ptr %4, align 4, !dbg !319
  br label %43, !dbg !319

43:                                               ; preds = %41
  %44 = load i32, ptr %2, align 4, !dbg !321
  br label %45, !dbg !321

45:                                               ; preds = %43
  br label %46, !dbg !323

46:                                               ; preds = %45
  br label %47, !dbg !321

47:                                               ; preds = %46
  br label %48, !dbg !319

48:                                               ; preds = %47
  br label %49, !dbg !317

49:                                               ; preds = %48
  br label %50, !dbg !315

50:                                               ; preds = %49
  ret void, !dbg !325
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !326 {
  ret void, !dbg !327
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !328 {
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqcount_rbegin(ptr noundef %0) #0 !dbg !330 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !331, !DIExpression(), !332)
    #dbg_declare(ptr %3, !333, !DIExpression(), !334)
  %4 = load ptr, ptr %2, align 4, !dbg !335
  %5 = call i32 @vatomic32_read_acq(ptr noundef %4), !dbg !336
  %6 = and i32 %5, -2, !dbg !337
  store i32 %6, ptr %3, align 4, !dbg !334
  %7 = load i32, ptr %3, align 4, !dbg !338
  ret i32 %7, !dbg !339
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqcount_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !340 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !343, !DIExpression(), !344)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !345, !DIExpression(), !346)
  call void @vatomic_fence_acq(), !dbg !347
  %5 = load ptr, ptr %3, align 4, !dbg !348
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !349
  %7 = load i32, ptr %4, align 4, !dbg !350
  %8 = icmp eq i32 %6, %7, !dbg !351
  ret i1 %8, !dbg !352
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !353 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !356, !DIExpression(), !357)
  ret void, !dbg !358
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

declare void @__VERIFIER_loop_bound(i32 noundef) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !359 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !364, !DIExpression(), !365)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !366, !srcloc !367
    #dbg_declare(ptr %3, !368, !DIExpression(), !369)
  %5 = load ptr, ptr %2, align 4, !dbg !370
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !371
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !372
  store i32 %7, ptr %4, align 4, !dbg !372
  %8 = load i32, ptr %4, align 4, !dbg !372
  store i32 %8, ptr %3, align 4, !dbg !369
  call void asm sideeffect "", "~{memory}"() #4, !dbg !373, !srcloc !374
  %9 = load i32, ptr %3, align 4, !dbg !375
  ret i32 %9, !dbg !376
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !377 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !380, !DIExpression(), !381)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !382, !DIExpression(), !383)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !384, !srcloc !385
  %6 = load ptr, ptr %3, align 4, !dbg !386
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !387
  %8 = load i32, ptr %4, align 4, !dbg !388
  store i32 %8, ptr %5, align 4, !dbg !389
  %9 = load i32, ptr %5, align 4, !dbg !389
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !389
  call void asm sideeffect "", "~{memory}"() #4, !dbg !390, !srcloc !391
  ret void, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !393 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !394, !srcloc !395
  fence release, !dbg !396
  call void asm sideeffect "", "~{memory}"() #4, !dbg !397, !srcloc !398
  ret void, !dbg !399
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !400 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !401, !DIExpression(), !402)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !403, !DIExpression(), !404)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !405, !srcloc !406
  %6 = load ptr, ptr %3, align 4, !dbg !407
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !408
  %8 = load i32, ptr %4, align 4, !dbg !409
  store i32 %8, ptr %5, align 4, !dbg !410
  %9 = load i32, ptr %5, align 4, !dbg !410
  store atomic i32 %9, ptr %7 release, align 4, !dbg !410
  call void asm sideeffect "", "~{memory}"() #4, !dbg !411, !srcloc !412
  ret void, !dbg !413
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !414 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !415, !DIExpression(), !416)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !417, !srcloc !418
    #dbg_declare(ptr %3, !419, !DIExpression(), !420)
  %5 = load ptr, ptr %2, align 4, !dbg !421
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !422
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !423
  store i32 %7, ptr %4, align 4, !dbg !423
  %8 = load i32, ptr %4, align 4, !dbg !423
  store i32 %8, ptr %3, align 4, !dbg !420
  call void asm sideeffect "", "~{memory}"() #4, !dbg !424, !srcloc !425
  %9 = load i32, ptr %3, align 4, !dbg !426
  ret i32 %9, !dbg !427
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !428 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !429, !srcloc !430
  fence acquire, !dbg !431
  call void asm sideeffect "", "~{memory}"() #4, !dbg !432, !srcloc !433
  ret void, !dbg !434
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!51, !52, !53, !54, !55, !56, !57}
!llvm.ident = !{!58}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_seq_cnt", scope: !2, file: !19, line: 11, type: !44, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqcount.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "3e0306502095a4c9313b7430af0ca317")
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
!16 = !{!17, !24, !29, !35, !0, !40, !42}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 38, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/seqcount.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "3e0306502095a4c9313b7430af0ca317")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 38, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 312, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 39)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 38, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 39, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 112, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 14)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 12, type: !6, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 12, type: !6, isLocal: false, isDefinition: true)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !45, line: 28, baseType: !46)
!45 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqcount.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "027a2fa2e7c02d9f480808800393fa53")
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !6, size: 32)
!51 = !{i32 7, !"Dwarf Version", i32 5}
!52 = !{i32 2, !"Debug Info Version", i32 3}
!53 = !{i32 1, !"wchar_size", i32 4}
!54 = !{i32 1, !"min_enum_size", i32 4}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"PIE Level", i32 2}
!57 = !{i32 7, !"frame-pointer", i32 2}
!58 = !{!"Debian clang version 19.1.7 (3+b1)"}
!59 = distinct !DISubprogram(name: "init", scope: !60, file: !60, line: 51, type: !61, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!60 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!61 = !DISubroutineType(types: !62)
!62 = !{null}
!63 = !DILocation(line: 53, column: 1, scope: !59)
!64 = distinct !DISubprogram(name: "post", scope: !60, file: !60, line: 60, type: !61, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!65 = !DILocation(line: 62, column: 1, scope: !64)
!66 = distinct !DISubprogram(name: "fini", scope: !60, file: !60, line: 69, type: !61, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 71, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "check", scope: !60, file: !60, line: 78, type: !61, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 80, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "writer_acquire", scope: !60, file: !60, line: 82, type: !71, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !6}
!73 = !{}
!74 = !DILocalVariable(name: "tid", arg: 1, scope: !70, file: !60, line: 82, type: !6)
!75 = !DILocation(line: 82, column: 26, scope: !70)
!76 = !DILocation(line: 84, column: 5, scope: !70)
!77 = !DILocation(line: 84, column: 5, scope: !78)
!78 = distinct !DILexicalBlock(scope: !70, file: !60, line: 84, column: 5)
!79 = !DILocation(line: 84, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !78, file: !60, line: 84, column: 5)
!81 = !DILocation(line: 84, column: 5, scope: !82)
!82 = distinct !DILexicalBlock(scope: !80, file: !60, line: 84, column: 5)
!83 = !DILocation(line: 85, column: 1, scope: !70)
!84 = distinct !DISubprogram(name: "writer_release", scope: !60, file: !60, line: 87, type: !71, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!85 = !DILocalVariable(name: "tid", arg: 1, scope: !84, file: !60, line: 87, type: !6)
!86 = !DILocation(line: 87, column: 26, scope: !84)
!87 = !DILocation(line: 89, column: 5, scope: !84)
!88 = !DILocation(line: 89, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !60, line: 89, column: 5)
!90 = !DILocation(line: 89, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !89, file: !60, line: 89, column: 5)
!92 = !DILocation(line: 89, column: 5, scope: !93)
!93 = distinct !DILexicalBlock(scope: !91, file: !60, line: 89, column: 5)
!94 = !DILocation(line: 90, column: 1, scope: !84)
!95 = distinct !DISubprogram(name: "reader_acquire", scope: !60, file: !60, line: 92, type: !71, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!96 = !DILocalVariable(name: "tid", arg: 1, scope: !95, file: !60, line: 92, type: !6)
!97 = !DILocation(line: 92, column: 26, scope: !95)
!98 = !DILocation(line: 94, column: 5, scope: !95)
!99 = !DILocation(line: 94, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !95, file: !60, line: 94, column: 5)
!101 = !DILocation(line: 94, column: 5, scope: !102)
!102 = distinct !DILexicalBlock(scope: !100, file: !60, line: 94, column: 5)
!103 = !DILocation(line: 94, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !102, file: !60, line: 94, column: 5)
!105 = !DILocation(line: 95, column: 1, scope: !95)
!106 = distinct !DISubprogram(name: "reader_release", scope: !60, file: !60, line: 97, type: !71, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!107 = !DILocalVariable(name: "tid", arg: 1, scope: !106, file: !60, line: 97, type: !6)
!108 = !DILocation(line: 97, column: 26, scope: !106)
!109 = !DILocation(line: 99, column: 5, scope: !106)
!110 = !DILocation(line: 99, column: 5, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !60, line: 99, column: 5)
!112 = !DILocation(line: 99, column: 5, scope: !113)
!113 = distinct !DILexicalBlock(scope: !111, file: !60, line: 99, column: 5)
!114 = !DILocation(line: 99, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !113, file: !60, line: 99, column: 5)
!116 = !DILocation(line: 100, column: 1, scope: !106)
!117 = distinct !DISubprogram(name: "main", scope: !60, file: !60, line: 155, type: !118, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!118 = !DISubroutineType(types: !119)
!119 = !{!120}
!120 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!121 = !DILocalVariable(name: "t", scope: !117, file: !60, line: 157, type: !122)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 96, elements: !126)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !124, line: 27, baseType: !125)
!124 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!125 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!126 = !{!127}
!127 = !DISubrange(count: 3)
!128 = !DILocation(line: 157, column: 15, scope: !117)
!129 = !DILocation(line: 164, column: 5, scope: !117)
!130 = !DILocation(line: 166, column: 5, scope: !117)
!131 = !DILocalVariable(name: "i", scope: !132, file: !60, line: 167, type: !13)
!132 = distinct !DILexicalBlock(scope: !117, file: !60, line: 167, column: 5)
!133 = !DILocation(line: 167, column: 21, scope: !132)
!134 = !DILocation(line: 167, column: 10, scope: !132)
!135 = !DILocation(line: 167, column: 28, scope: !136)
!136 = distinct !DILexicalBlock(scope: !132, file: !60, line: 167, column: 5)
!137 = !DILocation(line: 167, column: 30, scope: !136)
!138 = !DILocation(line: 167, column: 5, scope: !132)
!139 = !DILocation(line: 168, column: 33, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !60, line: 167, column: 47)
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
!151 = !DILocation(line: 171, column: 5, scope: !117)
!152 = !DILocalVariable(name: "i", scope: !153, file: !60, line: 172, type: !13)
!153 = distinct !DILexicalBlock(scope: !117, file: !60, line: 172, column: 5)
!154 = !DILocation(line: 172, column: 21, scope: !153)
!155 = !DILocation(line: 172, column: 10, scope: !153)
!156 = !DILocation(line: 172, column: 35, scope: !157)
!157 = distinct !DILexicalBlock(scope: !153, file: !60, line: 172, column: 5)
!158 = !DILocation(line: 172, column: 37, scope: !157)
!159 = !DILocation(line: 172, column: 5, scope: !153)
!160 = !DILocation(line: 173, column: 33, scope: !161)
!161 = distinct !DILexicalBlock(scope: !157, file: !60, line: 172, column: 54)
!162 = !DILocation(line: 173, column: 31, scope: !161)
!163 = !DILocation(line: 173, column: 56, scope: !161)
!164 = !DILocation(line: 173, column: 48, scope: !161)
!165 = !DILocation(line: 173, column: 15, scope: !161)
!166 = !DILocation(line: 174, column: 5, scope: !161)
!167 = !DILocation(line: 172, column: 50, scope: !157)
!168 = !DILocation(line: 172, column: 5, scope: !157)
!169 = distinct !{!169, !159, !170, !150}
!170 = !DILocation(line: 174, column: 5, scope: !153)
!171 = !DILocation(line: 176, column: 5, scope: !117)
!172 = !DILocation(line: 178, column: 5, scope: !117)
!173 = !DILocalVariable(name: "i", scope: !174, file: !60, line: 179, type: !13)
!174 = distinct !DILexicalBlock(scope: !117, file: !60, line: 179, column: 5)
!175 = !DILocation(line: 179, column: 21, scope: !174)
!176 = !DILocation(line: 179, column: 10, scope: !174)
!177 = !DILocation(line: 179, column: 28, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !60, line: 179, column: 5)
!179 = !DILocation(line: 179, column: 30, scope: !178)
!180 = !DILocation(line: 179, column: 5, scope: !174)
!181 = !DILocation(line: 180, column: 30, scope: !182)
!182 = distinct !DILexicalBlock(scope: !178, file: !60, line: 179, column: 47)
!183 = !DILocation(line: 180, column: 28, scope: !182)
!184 = !DILocation(line: 180, column: 15, scope: !182)
!185 = !DILocation(line: 181, column: 5, scope: !182)
!186 = !DILocation(line: 179, column: 43, scope: !178)
!187 = !DILocation(line: 179, column: 5, scope: !178)
!188 = distinct !{!188, !180, !189, !150}
!189 = !DILocation(line: 181, column: 5, scope: !174)
!190 = !DILocation(line: 188, column: 5, scope: !117)
!191 = !DILocation(line: 189, column: 5, scope: !117)
!192 = !DILocation(line: 191, column: 5, scope: !117)
!193 = distinct !DISubprogram(name: "verification_loop_bound", scope: !194, file: !194, line: 79, type: !71, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!194 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!195 = !DILocalVariable(name: "bound", arg: 1, scope: !193, file: !194, line: 79, type: !6)
!196 = !DILocation(line: 79, column: 35, scope: !193)
!197 = !DILocation(line: 81, column: 27, scope: !193)
!198 = !DILocation(line: 81, column: 5, scope: !193)
!199 = !DILocation(line: 82, column: 1, scope: !193)
!200 = distinct !DISubprogram(name: "writer", scope: !60, file: !60, line: 134, type: !201, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!201 = !DISubroutineType(types: !202)
!202 = !{!5, !5}
!203 = !DILocalVariable(name: "arg", arg: 1, scope: !200, file: !60, line: 134, type: !5)
!204 = !DILocation(line: 134, column: 14, scope: !200)
!205 = !DILocalVariable(name: "tid", scope: !200, file: !60, line: 136, type: !6)
!206 = !DILocation(line: 136, column: 15, scope: !200)
!207 = !DILocation(line: 136, column: 44, scope: !200)
!208 = !DILocation(line: 136, column: 32, scope: !200)
!209 = !DILocation(line: 137, column: 20, scope: !200)
!210 = !DILocation(line: 137, column: 5, scope: !200)
!211 = !DILocation(line: 138, column: 15, scope: !200)
!212 = !DILocation(line: 138, column: 5, scope: !200)
!213 = !DILocation(line: 139, column: 20, scope: !200)
!214 = !DILocation(line: 139, column: 5, scope: !200)
!215 = !DILocation(line: 140, column: 5, scope: !200)
!216 = distinct !DISubprogram(name: "reader", scope: !60, file: !60, line: 144, type: !201, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!217 = !DILocalVariable(name: "arg", arg: 1, scope: !216, file: !60, line: 144, type: !5)
!218 = !DILocation(line: 144, column: 14, scope: !216)
!219 = !DILocalVariable(name: "tid", scope: !216, file: !60, line: 146, type: !6)
!220 = !DILocation(line: 146, column: 15, scope: !216)
!221 = !DILocation(line: 146, column: 44, scope: !216)
!222 = !DILocation(line: 146, column: 32, scope: !216)
!223 = !DILocation(line: 147, column: 20, scope: !216)
!224 = !DILocation(line: 147, column: 5, scope: !216)
!225 = !DILocation(line: 148, column: 15, scope: !216)
!226 = !DILocation(line: 148, column: 5, scope: !216)
!227 = !DILocation(line: 149, column: 20, scope: !216)
!228 = !DILocation(line: 149, column: 5, scope: !216)
!229 = !DILocation(line: 151, column: 5, scope: !216)
!230 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 15, type: !71, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!231 = !DILocalVariable(name: "tid", arg: 1, scope: !230, file: !19, line: 15, type: !6)
!232 = !DILocation(line: 15, column: 21, scope: !230)
!233 = !DILocation(line: 17, column: 5, scope: !230)
!234 = !DILocation(line: 17, column: 5, scope: !235)
!235 = distinct !DILexicalBlock(scope: !230, file: !19, line: 17, column: 5)
!236 = !DILocation(line: 17, column: 5, scope: !237)
!237 = distinct !DILexicalBlock(scope: !235, file: !19, line: 17, column: 5)
!238 = !DILocation(line: 17, column: 5, scope: !239)
!239 = distinct !DILexicalBlock(scope: !237, file: !19, line: 17, column: 5)
!240 = !DILocalVariable(name: "s", scope: !230, file: !19, line: 18, type: !241)
!241 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !45, line: 29, baseType: !6)
!242 = !DILocation(line: 18, column: 16, scope: !230)
!243 = !DILocation(line: 18, column: 20, scope: !230)
!244 = !DILocation(line: 19, column: 11, scope: !230)
!245 = !DILocation(line: 20, column: 11, scope: !230)
!246 = !DILocation(line: 21, column: 31, scope: !230)
!247 = !DILocation(line: 21, column: 5, scope: !230)
!248 = !DILocation(line: 22, column: 1, scope: !230)
!249 = distinct !DISubprogram(name: "seqcount_wbegin", scope: !45, file: !45, line: 61, type: !250, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!250 = !DISubroutineType(types: !251)
!251 = !{!241, !252}
!252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!253 = !DILocalVariable(name: "sc", arg: 1, scope: !249, file: !45, line: 61, type: !252)
!254 = !DILocation(line: 61, column: 29, scope: !249)
!255 = !DILocalVariable(name: "s", scope: !249, file: !45, line: 63, type: !241)
!256 = !DILocation(line: 63, column: 16, scope: !249)
!257 = !DILocation(line: 63, column: 39, scope: !249)
!258 = !DILocation(line: 63, column: 20, scope: !249)
!259 = !DILocation(line: 64, column: 25, scope: !249)
!260 = !DILocation(line: 64, column: 29, scope: !249)
!261 = !DILocation(line: 64, column: 31, scope: !249)
!262 = !DILocation(line: 64, column: 5, scope: !249)
!263 = !DILocation(line: 65, column: 5, scope: !249)
!264 = !DILocation(line: 66, column: 12, scope: !249)
!265 = !DILocation(line: 66, column: 5, scope: !249)
!266 = distinct !DISubprogram(name: "seqcount_wend", scope: !45, file: !45, line: 75, type: !267, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!267 = !DISubroutineType(types: !268)
!268 = !{null, !252, !241}
!269 = !DILocalVariable(name: "sc", arg: 1, scope: !266, file: !45, line: 75, type: !252)
!270 = !DILocation(line: 75, column: 27, scope: !266)
!271 = !DILocalVariable(name: "s", arg: 2, scope: !266, file: !45, line: 75, type: !241)
!272 = !DILocation(line: 75, column: 42, scope: !266)
!273 = !DILocation(line: 77, column: 25, scope: !266)
!274 = !DILocation(line: 77, column: 29, scope: !266)
!275 = !DILocation(line: 77, column: 31, scope: !266)
!276 = !DILocation(line: 77, column: 5, scope: !266)
!277 = !DILocation(line: 78, column: 1, scope: !266)
!278 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 25, type: !71, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!279 = !DILocalVariable(name: "tid", arg: 1, scope: !278, file: !19, line: 25, type: !6)
!280 = !DILocation(line: 25, column: 21, scope: !278)
!281 = !DILocalVariable(name: "a", scope: !278, file: !19, line: 27, type: !6)
!282 = !DILocation(line: 27, column: 15, scope: !278)
!283 = !DILocalVariable(name: "b", scope: !278, file: !19, line: 28, type: !6)
!284 = !DILocation(line: 28, column: 15, scope: !278)
!285 = !DILocalVariable(name: "s", scope: !278, file: !19, line: 29, type: !241)
!286 = !DILocation(line: 29, column: 16, scope: !278)
!287 = !DILocation(line: 31, column: 5, scope: !278)
!288 = !DILocalVariable(name: "__tmp", scope: !289, file: !19, line: 31, type: !290)
!289 = distinct !DILexicalBlock(scope: !278, file: !19, line: 31, column: 5)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !291)
!291 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!292 = !DILocation(line: 31, column: 5, scope: !289)
!293 = !DILocation(line: 31, column: 5, scope: !294)
!294 = distinct !DILexicalBlock(scope: !295, file: !19, line: 31, column: 5)
!295 = distinct !DILexicalBlock(scope: !289, file: !19, line: 31, column: 5)
!296 = !DILocation(line: 32, column: 13, scope: !297)
!297 = distinct !DILexicalBlock(scope: !295, file: !19, line: 31, column: 14)
!298 = !DILocation(line: 32, column: 11, scope: !297)
!299 = !DILocation(line: 33, column: 13, scope: !297)
!300 = !DILocation(line: 33, column: 11, scope: !297)
!301 = !DILocation(line: 34, column: 13, scope: !297)
!302 = !DILocation(line: 34, column: 11, scope: !297)
!303 = !DILocation(line: 36, column: 5, scope: !295)
!304 = !DILocation(line: 36, column: 5, scope: !289)
!305 = distinct !{!305, !292, !304, !150}
!306 = !DILocation(line: 38, column: 5, scope: !307)
!307 = distinct !DILexicalBlock(scope: !308, file: !19, line: 38, column: 5)
!308 = distinct !DILexicalBlock(scope: !278, file: !19, line: 38, column: 5)
!309 = !DILocation(line: 38, column: 5, scope: !308)
!310 = !DILocation(line: 39, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !312, file: !19, line: 39, column: 5)
!312 = distinct !DILexicalBlock(scope: !278, file: !19, line: 39, column: 5)
!313 = !DILocation(line: 39, column: 5, scope: !312)
!314 = !DILocation(line: 41, column: 5, scope: !278)
!315 = !DILocation(line: 41, column: 5, scope: !316)
!316 = distinct !DILexicalBlock(scope: !278, file: !19, line: 41, column: 5)
!317 = !DILocation(line: 41, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !316, file: !19, line: 41, column: 5)
!319 = !DILocation(line: 41, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !318, file: !19, line: 41, column: 5)
!321 = !DILocation(line: 41, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !320, file: !19, line: 41, column: 5)
!323 = !DILocation(line: 41, column: 5, scope: !324)
!324 = distinct !DILexicalBlock(scope: !322, file: !19, line: 41, column: 5)
!325 = !DILocation(line: 42, column: 1, scope: !278)
!326 = distinct !DISubprogram(name: "verification_loop_begin", scope: !194, file: !194, line: 28, type: !61, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!327 = !DILocation(line: 31, column: 1, scope: !326)
!328 = distinct !DISubprogram(name: "verification_spin_start", scope: !194, file: !194, line: 33, type: !61, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!329 = !DILocation(line: 36, column: 1, scope: !328)
!330 = distinct !DISubprogram(name: "seqcount_rbegin", scope: !45, file: !45, line: 88, type: !250, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!331 = !DILocalVariable(name: "sc", arg: 1, scope: !330, file: !45, line: 88, type: !252)
!332 = !DILocation(line: 88, column: 29, scope: !330)
!333 = !DILocalVariable(name: "s", scope: !330, file: !45, line: 90, type: !241)
!334 = !DILocation(line: 90, column: 16, scope: !330)
!335 = !DILocation(line: 90, column: 39, scope: !330)
!336 = !DILocation(line: 90, column: 20, scope: !330)
!337 = !DILocation(line: 90, column: 43, scope: !330)
!338 = !DILocation(line: 91, column: 12, scope: !330)
!339 = !DILocation(line: 91, column: 5, scope: !330)
!340 = distinct !DISubprogram(name: "seqcount_rend", scope: !45, file: !45, line: 103, type: !341, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!341 = !DISubroutineType(types: !342)
!342 = !{!290, !252, !241}
!343 = !DILocalVariable(name: "sc", arg: 1, scope: !340, file: !45, line: 103, type: !252)
!344 = !DILocation(line: 103, column: 27, scope: !340)
!345 = !DILocalVariable(name: "s", arg: 2, scope: !340, file: !45, line: 103, type: !241)
!346 = !DILocation(line: 103, column: 42, scope: !340)
!347 = !DILocation(line: 105, column: 5, scope: !340)
!348 = !DILocation(line: 106, column: 31, scope: !340)
!349 = !DILocation(line: 106, column: 12, scope: !340)
!350 = !DILocation(line: 106, column: 38, scope: !340)
!351 = !DILocation(line: 106, column: 35, scope: !340)
!352 = !DILocation(line: 106, column: 5, scope: !340)
!353 = distinct !DISubprogram(name: "verification_spin_end", scope: !194, file: !194, line: 38, type: !354, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!354 = !DISubroutineType(types: !355)
!355 = !{null, !120}
!356 = !DILocalVariable(name: "v", arg: 1, scope: !353, file: !194, line: 38, type: !120)
!357 = !DILocation(line: 38, column: 27, scope: !353)
!358 = !DILocation(line: 41, column: 1, scope: !353)
!359 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !360, file: !360, line: 201, type: !361, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!360 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!361 = !DISubroutineType(types: !362)
!362 = !{!6, !363}
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!364 = !DILocalVariable(name: "a", arg: 1, scope: !359, file: !360, line: 201, type: !363)
!365 = !DILocation(line: 201, column: 33, scope: !359)
!366 = !DILocation(line: 203, column: 5, scope: !359)
!367 = !{i64 2147940645}
!368 = !DILocalVariable(name: "tmp", scope: !359, file: !360, line: 204, type: !6)
!369 = !DILocation(line: 204, column: 15, scope: !359)
!370 = !DILocation(line: 205, column: 10, scope: !359)
!371 = !DILocation(line: 205, column: 13, scope: !359)
!372 = !DILocation(line: 204, column: 32, scope: !359)
!373 = !DILocation(line: 206, column: 5, scope: !359)
!374 = !{i64 2147940691}
!375 = !DILocation(line: 207, column: 12, scope: !359)
!376 = !DILocation(line: 207, column: 5, scope: !359)
!377 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !360, file: !360, line: 459, type: !378, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !363, !6}
!380 = !DILocalVariable(name: "a", arg: 1, scope: !377, file: !360, line: 459, type: !363)
!381 = !DILocation(line: 459, column: 34, scope: !377)
!382 = !DILocalVariable(name: "v", arg: 2, scope: !377, file: !360, line: 459, type: !6)
!383 = !DILocation(line: 459, column: 47, scope: !377)
!384 = !DILocation(line: 461, column: 5, scope: !377)
!385 = !{i64 2147942157}
!386 = !DILocation(line: 462, column: 23, scope: !377)
!387 = !DILocation(line: 462, column: 26, scope: !377)
!388 = !DILocation(line: 462, column: 30, scope: !377)
!389 = !DILocation(line: 462, column: 5, scope: !377)
!390 = !DILocation(line: 463, column: 5, scope: !377)
!391 = !{i64 2147942203}
!392 = !DILocation(line: 464, column: 1, scope: !377)
!393 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !360, file: !360, line: 49, type: !61, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!394 = !DILocation(line: 51, column: 5, scope: !393)
!395 = !{i64 2147939881}
!396 = !DILocation(line: 53, column: 5, scope: !393)
!397 = !DILocation(line: 55, column: 5, scope: !393)
!398 = !{i64 2147939927}
!399 = !DILocation(line: 56, column: 1, scope: !393)
!400 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !360, file: !360, line: 446, type: !378, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!401 = !DILocalVariable(name: "a", arg: 1, scope: !400, file: !360, line: 446, type: !363)
!402 = !DILocation(line: 446, column: 34, scope: !400)
!403 = !DILocalVariable(name: "v", arg: 2, scope: !400, file: !360, line: 446, type: !6)
!404 = !DILocation(line: 446, column: 47, scope: !400)
!405 = !DILocation(line: 448, column: 5, scope: !400)
!406 = !{i64 2147942073}
!407 = !DILocation(line: 449, column: 23, scope: !400)
!408 = !DILocation(line: 449, column: 26, scope: !400)
!409 = !DILocation(line: 449, column: 30, scope: !400)
!410 = !DILocation(line: 449, column: 5, scope: !400)
!411 = !DILocation(line: 450, column: 5, scope: !400)
!412 = !{i64 2147942119}
!413 = !DILocation(line: 451, column: 1, scope: !400)
!414 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !360, file: !360, line: 186, type: !361, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!415 = !DILocalVariable(name: "a", arg: 1, scope: !414, file: !360, line: 186, type: !363)
!416 = !DILocation(line: 186, column: 33, scope: !414)
!417 = !DILocation(line: 188, column: 5, scope: !414)
!418 = !{i64 2147940561}
!419 = !DILocalVariable(name: "tmp", scope: !414, file: !360, line: 189, type: !6)
!420 = !DILocation(line: 189, column: 15, scope: !414)
!421 = !DILocation(line: 190, column: 10, scope: !414)
!422 = !DILocation(line: 190, column: 13, scope: !414)
!423 = !DILocation(line: 189, column: 32, scope: !414)
!424 = !DILocation(line: 191, column: 5, scope: !414)
!425 = !{i64 2147940607}
!426 = !DILocation(line: 192, column: 12, scope: !414)
!427 = !DILocation(line: 192, column: 5, scope: !414)
!428 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !360, file: !360, line: 34, type: !61, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!429 = !DILocation(line: 36, column: 5, scope: !428)
!430 = !{i64 2147939797}
!431 = !DILocation(line: 38, column: 5, scope: !428)
!432 = !DILocation(line: 40, column: 5, scope: !428)
!433 = !{i64 2147939843}
!434 = !DILocation(line: 41, column: 1, scope: !428)
