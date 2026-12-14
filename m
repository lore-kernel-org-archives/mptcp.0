Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274103;
	b=o/FExUX0/FEX1im2L5KMmWg9Gk70WzTIiUZC9Lc1cuExZCNBs78cD4Mbxok8f1lch12U
	 d5QZbS+ZuCaVxdHA+9e0n3/Zn5IYLO8nCJmRGB+t12U3RIhW6jZKnKEV9MefF9JFlmkz5
	 i035F09Lp6DHMdklKhk03/o3EAVLMw5DVVjbAxDjXIyOSEKCQA1Gyc9q/6BeRxy0n2mhI
	 GkUJOjENTjCCpACZXFPRkd3wCzvLOOBvPhMTmwF4z9ANHQRwKuq4uNkKQQagv/mqFRfwB
	 KGKz3LJjKOlWy93FALd0VPjYsEXuOXJqX9RkWSlaEiF9rgNEM/Nx/NhLNFtWlIlSMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274103;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TaLMYya3is/CdeOZHNKbRYY4EzjTPf6LDDwry+2YRsI=;
	b=QpuvlssDohcbQ6TmSEBI3fsv3ZgnIRCLrczkpQ0kABJUMmXZGGtg3ix7AxCFAb/DM6qg
	 6BVAW6hBTuSC//n+KevUXMkMxtO1PhpUwHyHELMe4jfjv0mXvwhkiyLRobUhiY16pXWKQ
	 EVswcHBTBvFpR1U4gcniuqxIB1hx7Sdkq/BnbD50TbFy0yJMyJeZfsCL+9Th/uxyDzG6P
	 fN+O/sFSMIPbrLHjqVYEC/wslqNpe++FsioKhCwbkBIL4Ss0kmLd1H7rxN2+gJMKJ9/d1
	 3pW3X2NoDlHl3K6o6nXyEqW1E8nO6QzsCiMMccYKkpkEZTx3topJgvpu0HF6GV6RoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYQFGcUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A69F606A31D;
	Mon, 14 Dec 2026 18:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYQFGcUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0FE1F01567;
	Mon, 14 Dec 2026 18:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274102;
	bh=TaLMYya3is/CdeOZHNKbRYY4EzjTPf6LDDwry+2YRsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EYQFGcUKbq4aFB86JyFaYwEoIC/e2o+iCUbR3JTpgyz+Zo6mcOxqh3eNUQ3ptmJz2
	 pmmKavz3pKji/kaM7dh/zaQ54us+Gy9SMVFMnyBLUJnj3NiTvWKby//sdBWu8Tk4+m
	 45mR9WrMoFnywzA19MY9ugPSvZVouBu92GhjidhWVS5yNRp/YJS3jEzg1hG5ar5wnQ
	 6pviSFUPk4Di9niFaZxYGUfSOelhu4AWmLq+NsMsShmZaCjwweV34nw2UvELTHf2+p
	 tLam1RZSO2o6NStMrH8jGec9tHwzz7V48TNGwex9eCy7L0aDb08sfT61HDyvUcIXhm
	 UAUm4TMUfdpfw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:19 +0100
Subject: [PATCH net-next 09/13] selftests: mptcp: join: check re-adding
 signal+subflow ID 0 endp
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-9-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2984; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9+4y1NAabiaeHp3LWQ266ZgyZcwKeW4Dl3RUU1yzBJ4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLG8869X677x4jd5lu88L6i3/XdDYFro0aWty+J3vC
 7Pe9d2f3FHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRgyGMDAs2T5DP/bMzzDPh
 t5/00ZZLOvG/ygsdV8l0qu1nWn9kvhjD/9rDkmUOU6L7cv8qnp6psK7kyrw/V2y9bPctC4t68rD
 mGysA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

This test extends "delete and re-add" to validate the previous commit:
when the endpoint linked to the initial subflow (ID 0) had both the
signal and subflow flags, it was counted as used each time it was
re-added, while this counter is not decremented for this special
endpoint. Once the counter reached the number of subflow endpoints, no
more subflows were created.

From the second round, this endpoint is now re-added with the signal
flag too: without the previous commit, the subflow is not re-created at
the third round.

The ADD_ADDR sent at these two rounds are dropped, and not
retransmitted: if the server received them before the new subflow, it
would try to connect back to the address and port of the client, and
fail, which would change the counters. If they cannot be dropped, e.g.
with an older version of nft, the signal flag is not added, and the
subtest is marked as skipped.

The 'Fixes' tag here below is the same as the one from the previous
commit: this patch here is not fixing anything wrong in the selftests,
but it validates the previous fix for an issue introduced by this commit
ID.

Fixes: 9366922adc6a ("mptcp: pm: fix ID 0 endp usage after multiple re-creations")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index c3ccce96b45b..4c045532f137 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -4387,17 +4387,26 @@ endpoint_tests()
 		ip netns exec "${ns2}" nft insert rule ip filter OUTPUT \
 			ip saddr 10.0.1.2 meta l4proto tcp \
 			"${RM_ADDR_OFFSETS}" drop || nft=0
-		local i
+		# No ADD_ADDR to ns1: it could try to connect back to ns2's port
+		local i flags="subflow" signal="signal,subflow"
+		ip netns exec "${ns2}" sysctl -q net.mptcp.add_addr_timeout=0
+		if ! ip netns exec "${ns2}" nft insert rule ip filter OUTPUT \
+				meta l4proto tcp \
+				tcp option mptcp subtype add-addr drop; then
+			mark_as_skipped "unable to set the 'add addr' rule"
+			signal="subflow"
+		fi
 		for i in $(seq 3); do
 			pm_nl_del_endpoint $ns2 1 10.0.1.2
 			sleep 0.5
 			chk_subflow_nr "after delete id 0 ($i)" 2
 			chk_mptcp_info subflows 2 subflows 2 # only decr for additional sf
 
-			pm_nl_add_endpoint $ns2 10.0.1.2 id 1 dev ns2eth1 flags subflow
+			pm_nl_add_endpoint $ns2 10.0.1.2 id 1 dev ns2eth1 flags "${flags}"
 			wait_mpj $((3 + i))
 			chk_subflow_nr "after re-add id 0 ($i)" 3
 			chk_mptcp_info subflows 3 subflows 3
+			flags="${signal}" # ID 0 not counted as used either
 		done
 		[ "${nft}" = 1 ] && ip netns exec "${ns2}" nft flush chain ip filter OUTPUT
 

-- 
2.55.0

