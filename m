Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421207;
	b=AcEKmCnU2LF+a4pkeaI9NHILflyJiURivRYcn4q36f8tm+0aGZgHTo4YN1tATZPc9TVs
	 2jYrRT0cUjwm6vodPAB0l0FdeR/sksPRGqqf7noJX7YAXyEWHxmodJyddIVGsMeud0XZ+
	 NNJXZ1lbvnPL0waWi4v7JklWADzS0udEUmZIvDgwSRSY43SM+WsSW/B3WxK50p3tYl3hD
	 VKgbHUInd2s2N7tzSa5UzjeYTS/9Uw4cuI108MdCC4OZEBpqNBNG8QmxM3r04J4T9+KU1
	 Yxnuan82CkAFP53nlLYDgls5CYT4wIF4M1NvpAabuGlBnv9TtQPNyxnfyoUje78fo7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421207;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cONCgDjaSrg03cbyJ8iJp1/YuCa/+eQ1lgw2UqCI7WA=;
	b=e5mTIekm0xL5XTONr7TcbIrJdxgQy+1GXetTsSTolPAGi+joR6YknAcII0Ky5elXzUds
	 /bLwxL31mg7Qpq+KJyfxtKd4+Ittl5d2abZxAnipr6v9ue6IMFwinhFwKWOVaHmIXVXu3
	 JXbR0/8VAvduz6Q/sy4Itecv7fVHwSz/ib0E03WSyZFHLSZdJbKblCMhzmu7LJDtBgzg7
	 RprV2pbMiq1YJzqftgat1UpcgY1SVvSegqEf9sONb3q1pegAGz9E/w8ESTsFYZyNNMjLU
	 bljKxJYaXIri3VzmNObLt2+N5LK6bbg3u+tA8yxXfdDL3kibpxr5ZHh4/rfj/TPUQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojYJE1WP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F58E606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojYJE1WP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26961F01566;
	Wed, 16 Dec 2026 11:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421207;
	bh=cONCgDjaSrg03cbyJ8iJp1/YuCa/+eQ1lgw2UqCI7WA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ojYJE1WPFynseni2rjC1Bpf5BvmStwgp600P8K46LYmsyNV3pGz883/DEuNt9vkES
	 CV48nUNaCUQooaMVpLRtLIkeh2hVJTNmZTO8zMEvrYFUJgoV2tJt4RbfmJ2SHufYge
	 6XaEDAMx6gEwi8d7zAY0l6CvlApPVpSkdiDYRaPS1/OKTof8Xd+eZyrFdTC1l8o73J
	 z0FaWchAfBAk7yFjPqn7k15EnEMSnIs+m58JfTlfOn1DX1KC8/M9q+ODSIC+c/xqZI
	 CpU1y1d9ADi0a9cmB4JsAOh4zjBTmy0eb4YmFdhOBaQSVlQ4fjMp3LStK81Pt4ahZI
	 /Jz2y7aWTgc+w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:49 +0100
Subject: [PATCH mptcp-next mptcp-net v5 11/12] selftests: mptcp: join:
 explicitly remove userspace pm addresses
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-11-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2745; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=nkOVz8imDxLyI2jMCTdoVPVKwNaIc0xsc3AufIObyRI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKnqWp//a8Uzj3/LCAN6/0XNv1yUvlT/44mFF0vayd
 dFyq9Q/d5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzE+DwjQ1uJXcHRXZXzBHuS
 N00v+ap7RcRzufjpd412Kw8YKXpPlWH4w3X83IQVQrttr+ezaSTcKfRw5+jY8HLDh9STSQt3CTf
 58AEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when a REMOVE_ADDR is sent by the userspace PM, they are no longer
removed when a subflow is deleted.

To make the userspace PM selftests in mptcp_join.sh pass, explicitly
call userspace_pm_rm_addr() to remove the address IDs, and adjust the
chk_rm_nr counters to match the total number of RM_ADDR sent. No
RM_ADDR is sent for an address that is no longer used, and not
announced: in this case, there is no need to wait for it.

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/176327823995be8f450b6e654306b87e8ff23593.1782513313.git.tanggeliang@kylinos.cn
    commit message reworded, and no wait when no RM_ADDR is sent.
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 938a899858f6..457b5aa10cbd 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -3866,7 +3866,7 @@ userspace_pm_add_addr()
 	ip netns exec $1 ./pm_nl_ctl ann $2 token $tk id $3
 }
 
-# $1: ns ; $2: id
+# $1: ns ; $2: id ; [ $3: "nowait" if no RM_ADDR is sent ]
 userspace_pm_rm_addr()
 {
 	local evts=$evts_ns1
@@ -3882,7 +3882,7 @@ userspace_pm_rm_addr()
 
 	cnt=$(rm_addr_count ${peer})
 	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
-	wait_rm_addr ${peer} "${cnt}"
+	[ "$3" == "nowait" ] || wait_rm_addr ${peer} "${cnt}"
 }
 
 # $1: ns ; $2: addr ; $3: id
@@ -4163,11 +4163,12 @@ userspace_tests()
 		userspace_pm_chk_get_addr "${ns1}" "10" "id 10 flags signal 10.0.2.1"
 		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
 		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		userspace_pm_rm_addr $ns1 10
 		userspace_pm_chk_dump_addr "${ns1}" \
 			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
 		userspace_pm_rm_addr $ns1 20
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
-		chk_rm_nr 1 1 invert
+		chk_rm_nr 2 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		kill_events_pids
@@ -4193,6 +4194,7 @@ userspace_tests()
 			"subflow"
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		userspace_pm_rm_addr $ns2 20 nowait
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"" \
 			"after rm_sf 20"

-- 
2.55.0

