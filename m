Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023988;
	b=QvuzKe07PBdAmmH/vtIvxsT3uJZhV2ggJwoKh4Bbct0FMlK1guXCXrydh+ExplS1Shp3
	 kxyYALY/IylFYqBXHWqWbBSXoX6HoeVTONv7g5wFw6VC0swtvAE+5zDjWIAy5c2Wg6Epb
	 TCbB4ZgbbdNeX484mbw0Ayysnzwsa/WJyEWB77NeRQG3XHlswLhMSKOhpoxpw8OyyW+kT
	 QRX6bhxoOf6KHsFQeoDC1DfZ0c/jcnV3ox2pGFwbeWVXEfYiGH4h04EMcUv7j4VUpSBvA
	 SgBt/zaTWUY9KE4T/egtH54a73JznewJkFbye+B7xsifHaa0gXGRmGmbpxS9c3OSEJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023988;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6saqA4RQy02p7REjSWFy5u6NmzOoymt+lDSREc4p60E=;
	b=2pfw3XUU6L7OA5g/HNRaPevlHBpnkIKtw4utu5RT4DHcomT7j2XZ4YNo5sa3UuvlN1i7
	 DayXJnyVoYp+83Lz1buZBN0UNFc9q3EN+OdYxB5kRa5T3R9O8g4zqTM+FYG085EZ9h4t+
	 zueCWIjWqQ5ZnYB3XofbceS37IBsyVIf15Uz/IqbiRB1YJQu0i2P8OCxJisMV2yRZth4A
	 ZmSLKq4MM8IQp+0/zCWmQLBOlxnneMNkv/FjlvIpo5wfYVNRhhaOZ3ASJf3Zahm7KSHdI
	 cJ1QdHbGtqwo0Yvqt0bV+2S43RYfSz8qRSwy2DgYwBvR+om6qAuNJsbHyP4AeNs8epQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLhEL3zx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63E9606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLhEL3zx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEDB01F000E4;
	Wed, 23 Dec 2026 11:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023987;
	bh=6saqA4RQy02p7REjSWFy5u6NmzOoymt+lDSREc4p60E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lLhEL3zxHY0TNIc4IqhLL5gtWT1QOse95wmvG6ATrEh4iWUhsKsaSG3Z7dNDXKULM
	 A3VFIIgynHDwgiymC+b9wnXJb7UlmSwpWL1kHiQt9M0nnVYmdRrugQB1cTarsPINDp
	 d/eYYVNOitJBFQ4wqMh/mQUgFBaaUCSXSeUyvh77mejM69XfcAYamPySBJBkZ2wg71
	 nX2r/JHBxkxdJIsZ6Lqou/gmB1tLqTFudw+fmD+gBJ6t67v5jEY91YOmoNHf5JjbLe
	 j4qIKNNmCa4Z7AvhmeT6JMXUu/1E2RGfQEAmjRRlQq+qFoXwuCwLoh3kxIsXjN02hA
	 Qw7Tm0J2h1Hcw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:25 +0100
Subject: [PATCH mptcp-next v7 5/9] selftests: mptcp: join: adapt to MPJ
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-5-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4865; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=DTLYXhRw/OF/0ea26eoyBGrfjXaRfp2pEQk/HD/f9gA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V2sISSd57Uv69Twl3PS24D6dtefsJ09can5+0vGPz
 xOvnXnp1VHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRGesYGdZHbr6W/GB/kN+s
 hVZ8ZztVVwS2s/7SmjpDXtyOg39CrzHD//oFFWr1dlu36ARv+NGdGXQq54PmmyvHC169We8gJHi
 ugQ8A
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
index 8ba3b00bf1e4..1656bc7eed4a 100755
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

