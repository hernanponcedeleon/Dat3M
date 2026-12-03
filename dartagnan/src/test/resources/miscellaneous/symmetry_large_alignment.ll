; ModuleID = 'benchmarks/miscellaneous/symmetry_large_alignment.c'
source_filename = "benchmarks/miscellaneous/symmetry_large_alignment.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !0
@.str = private unnamed_addr constant [27 x i8] c"symmetry_large_alignment.c\00", align 1, !dbg !8
@.str.1 = private unnamed_addr constant [44 x i8] c"p == NULL || (uintptr_t) p % alignment == 0\00", align 1, !dbg !13

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !32 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  %3 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !37, !DIExpression(), !39)
  store i64 4294967296, ptr %2, align 8, !dbg !39
    #dbg_declare(ptr %3, !40, !DIExpression(), !41)
  %4 = call align 4294967296 ptr @aligned_alloc(i64 noundef 4294967296, i64 noundef 4294967296) #3, !dbg !42
  store ptr %4, ptr %3, align 8, !dbg !41
  %5 = load ptr, ptr %3, align 8, !dbg !43
  %6 = icmp eq ptr %5, null, !dbg !44
  br i1 %6, label %12, label %7, !dbg !45

7:                                                ; preds = %0
  %8 = load ptr, ptr %3, align 8, !dbg !46
  %9 = ptrtoint ptr %8 to i64, !dbg !47
  %10 = urem i64 %9, 4294967296, !dbg !48
  %11 = icmp eq i64 %10, 0, !dbg !49
  br label %12, !dbg !45

12:                                               ; preds = %7, %0
  %13 = phi i1 [ true, %0 ], [ %11, %7 ]
  %14 = xor i1 %13, true, !dbg !50
  %15 = zext i1 %14 to i32, !dbg !50
  %16 = sext i32 %15 to i64, !dbg !50
  %17 = icmp ne i64 %16, 0, !dbg !50
  br i1 %17, label %18, label %20, !dbg !50

18:                                               ; preds = %12
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 12, ptr noundef @.str.1) #4, !dbg !50
  unreachable, !dbg !50

19:                                               ; No predecessors!
  br label %21, !dbg !50

20:                                               ; preds = %12
  br label %21, !dbg !50

21:                                               ; preds = %20, %19
  ret i32 0, !dbg !51
}

; Function Attrs: allocsize(1)
declare ptr @aligned_alloc(i64 noundef, i64 noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { allocsize(1) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { allocsize(1) }
attributes #4 = { cold noreturn }

!llvm.module.flags = !{!18, !19, !20, !21, !22, !23}
!llvm.dbg.cu = !{!24}
!llvm.ident = !{!31}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 12, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_large_alignment.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "8cfb143093dc3aa598e5e864f7b3395d")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !6)
!4 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!5 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!6 = !{!7}
!7 = !DISubrange(count: 5)
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression())
!9 = distinct !DIGlobalVariable(scope: null, file: !2, line: 12, type: !10, isLocal: true, isDefinition: true)
!10 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 216, elements: !11)
!11 = !{!12}
!12 = !DISubrange(count: 27)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(scope: null, file: !2, line: 12, type: !15, isLocal: true, isDefinition: true)
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 352, elements: !16)
!16 = !{!17}
!17 = !DISubrange(count: 44)
!18 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!19 = !{i32 7, !"Dwarf Version", i32 5}
!20 = !{i32 2, !"Debug Info Version", i32 3}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"uwtable", i32 1}
!23 = !{i32 7, !"frame-pointer", i32 4}
!24 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !25, globals: !30, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!25 = !{!26, !27}
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !28, line: 34, baseType: !29)
!28 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_types/_uintptr_t.h", directory: "", checksumkind: CSK_MD5, checksum: "e70ae655dd1b9d4ae0b1dcc073f5b7e4")
!29 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!30 = !{!0, !8, !13}
!31 = !{!"Homebrew clang version 23.1.0"}
!32 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 8, type: !33, scopeLine: 9, spFlags: DISPFlagDefinition, unit: !24, retainedNodes: !36)
!33 = !DISubroutineType(types: !34)
!34 = !{!35}
!35 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!36 = !{}
!37 = !DILocalVariable(name: "alignment", scope: !32, file: !2, line: 10, type: !38)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!39 = !DILocation(line: 10, column: 25, scope: !32)
!40 = !DILocalVariable(name: "p", scope: !32, file: !2, line: 11, type: !26)
!41 = !DILocation(line: 11, column: 11, scope: !32)
!42 = !DILocation(line: 11, column: 15, scope: !32)
!43 = !DILocation(line: 12, column: 12, scope: !32)
!44 = !DILocation(line: 12, column: 14, scope: !32)
!45 = !DILocation(line: 12, column: 22, scope: !32)
!46 = !DILocation(line: 12, column: 37, scope: !32)
!47 = !DILocation(line: 12, column: 25, scope: !32)
!48 = !DILocation(line: 12, column: 39, scope: !32)
!49 = !DILocation(line: 12, column: 51, scope: !32)
!50 = !DILocation(line: 12, column: 5, scope: !32)
!51 = !DILocation(line: 13, column: 5, scope: !32)
