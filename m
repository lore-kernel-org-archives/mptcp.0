Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764611;
	b=Tpey1rQbYemFRtBLZCQLZEtkMKDe61LBkKilN2/FeLCg0xW1y92TTDoty4IyB2MFsR8V
	 M0KiuTQ4S6FuM4DKTcH0GlZOOyS/shI12DtAGzsehjWbwKZeXqOM2sc0qw9rxuxfq3yTi
	 LiOYeON7BIyxT1uWdbnu2pu0n/d28Edl6dfUjna9M3+2+dGI4c7agt3opdmbzhTNZZPYy
	 Nz2VMGCG1HbQMw0jU8lBLBLkch+JAFu0BetpUglmYCgswndTYsHLUyxB85gc7H8Vr6dN1
	 ewniEcodIWHEJE/Oz13cooyc/BLAc+VNj9bVAO73r3bLABK2jKKjxTx7cXwEv1zJZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764611;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9cnnqi07DkWtGZe7uKTku7NrgaRP6ckdeRtZAbm086I=;
	b=dAfbq1P7qlVH2SVZA3vvHXMfeML0xp5LdmCOfLsi1ZYFmJk1mRCwJkUhbmnAKk+Zc3d7
	 UAhfhfkQKD7fXmVnafUQqc45NskTCk/vwnq0z7+OBXyciuTnc/VK80T7QxT/evi96PFpm
	 yfyKvuLSjSZfFWF9ve52f/E/PYSOKvnfyKPM5ZbzIGbr04L7B83EXvtqE0qTJOJZLRlnn
	 LpUrlL9WnKWs7iaGRs4bxO5UHJHP5KgxQhYR0sezWd82c9PZtcGmLAYy58SbjcoOem4wB
	 mH0szC7So7ecZlzxoYUJ31qf8pP41RcDejwgyo4qMi919yaHA3rS0D99B8cE/giLbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG4RWh0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19D8606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG4RWh0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B681C1F000DA;
	Sun, 20 Dec 2026 11:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764611;
	bh=9cnnqi07DkWtGZe7uKTku7NrgaRP6ckdeRtZAbm086I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AG4RWh0ImMKbfsx0GXqFr0vN3QQh/MQMi0NGND+emukLHC/+e+0qbbSOoeFO5rG6b
	 F9XOC7PWfWojeG8sqh/NXk78OcozyogGuzhZpWrxBcr/JwqVTmHTU1/zRPwQlcdYa9
	 8R9L8BjsVFyJU22YE0KO/V2bkcTzzO5B+7fsnvSqh9Z/nIzeOepKnDj0O9pCS5Rhyc
	 fRTUYV7uqOrpKQgR7AkOg5SWZtuG+hDBOxEXgdom2L+4aUMLsD5BoNiPYQg6lZ+s0A
	 E3oYchUqIbptdYW88UWuXKE9WV7gTzY69B4k+IOy9a7zrXi0AJ+J+bSE8BQWqJ5b6O
	 ahPQpjjQ9LPow==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 12:02:11 +0100
Subject: [PATCH mptcp-next v5 4/7] selftests: mptcp: join: adapt to MPJ
 rejected earlier
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-mptcp-reset-mpj-early-v5-4-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4865; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2CFi073Msi/kaGg48g8i8AvkJ/JvlA+oLzi9MELJNvk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/7mPSr0TOuCSpfxo6rAT63mnQmhHB+v/X6cdPhcI
 tt1tSunOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZyxZHhn9L2M/v+e1+VPPJq
 qrp4WevhP065F9YoH/jlPvtd+brKOBaG/y7nTraqRn+1PcvmfL3sz34XbkkFE37L0EO/v76boj3
 jMRMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the previous patch, an MP_JOIN that is not allowed is rejected
when its SYN is received: no SYN+ACK is sent, and this is tracked with
the new MPJoinDisallowed MIB counter. The subtests expecting such joins
to be rejected later, with the MPJoinRejected counter, need to be
adapted.

This early check being racy, a join can still be rejected after the
SYN+ACK, if the second MP_JOIN is processed before the end of the 3WHS
of the first one, which completes the limit of subflows. In this case,
the MPJoinRejected counter is used, as with older kernels not following
this new behaviour, which also need to be supported. One exception for
the SYN cookies case with older kernels: the reject was already done
early, but MPJoinRejected was used instead.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v4:
 - New, split from the previous patch. (Geliang)
 - Only tolerate joins rejected after the SYN+ACK when other joins are
   accepted, the only racy case. (Sashiko)
v3, in the previous patch:
 - Tolerate joins rejected after the SYN+ACK, as the early check is
   racy, and avoid exiting silently when the counter is missing.
   (Clashiko)
v2, in the previous patch:
 - Support older kernels with the previous behaviour.
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 44 ++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 4c045532f137..54c7ea99264d 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -78,6 +78,7 @@ unset join_ack_no_mpjoin
 unset join_ack_no_ctx
 unset join_not_established
 unset join_no_id_found
+unset join_disallowed
 
 unset rst_md5sig
 unset rst_dss
@@ -1595,6 +1596,7 @@ chk_join_nr()
 	local ack_no_ctx=${join_ack_no_ctx:-0}
 	local not_established=${join_not_established:-0}
 	local no_id_found=${join_no_id_found:-0}
+	local disallowed=${join_disallowed:-0}
 	local rc=${KSFT_PASS}
 	local count
 	local with_cookie
@@ -1613,6 +1615,23 @@ chk_join_nr()
 	fi
 
 	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
+
+	# Racy early reject with accepted joins: if missed, rejected after the
+	# SYN+ACK, as on old kernels without this counter, except with cookies.
+	if [ "${disallowed}" -gt 0 ]; then
+		count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
+		if [ -z "${count}" ]; then
+			syn_rej=$((syn_rej + disallowed))
+			[ "${with_cookie}" = 2 ] ||
+				syn_ack_nr=$((syn_ack_nr + disallowed))
+		elif [ "${ack_nr}" -gt 0 ] &&
+		     [ "${count}" -lt "${disallowed}" ]; then
+			syn_rej=$((syn_rej + disallowed - count))
+			syn_ack_nr=$((syn_ack_nr + disallowed - count))
+			disallowed=${count}
+		fi
+	fi
+
 	count=$(mptcp_lib_get_counter ${ns2} "MPTcpExtMPJoinSynAckRx")
 	if [ -z "$count" ]; then
 		rc=${KSFT_SKIP}
@@ -1701,6 +1720,13 @@ chk_join_nr()
 		fail_test "got $count JOIN[s] no id found expected $no_id_found"
 	fi
 
+	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
+	if [ -n "$count" ] && [ "$count" != "$disallowed" ]; then
+		rc=${KSFT_FAIL}
+		print_check "join disallowed"
+		fail_test "got $count JOIN[s] disallowed expected $disallowed"
+	fi
+
 	print_results "join Rx" ${rc}
 
 	join_syn_tx="${join_syn_tx:-${syn_nr}}" \
@@ -2180,8 +2206,8 @@ subflows_tests()
 		pm_nl_set_limits $ns2 0 1
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 	fi
 
 	# subflow
@@ -2210,8 +2236,8 @@ subflows_tests()
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		pm_nl_add_endpoint $ns2 10.0.2.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 2 2 1
+		join_disallowed=1 \
+			chk_join_nr 2 1 1
 	fi
 
 	# single subflow, dev
@@ -3546,7 +3572,7 @@ syncookies_tests()
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		pm_nl_add_endpoint $ns2 10.0.2.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
+		join_disallowed=1 \
 			chk_join_nr 2 1 1
 	fi
 
@@ -4092,8 +4118,8 @@ userspace_tests()
 		pm_nl_set_limits $ns2 1 1
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 	fi
 
 	# userspace pm type does not send join
@@ -4116,8 +4142,8 @@ userspace_tests()
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		sflags=backup speed=slow \
 			run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 		chk_prio_nr 0 0 0 0
 	fi
 

-- 
2.55.0

