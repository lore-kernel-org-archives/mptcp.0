Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885202;
	b=pBN+QyvrDODupl6r44iTUHUFEhRKPR6cpsni7VOh3KudRjMBta4JJbi0tnn9FCMmLoMT
	 GsNCw+6JInrqM2yES7egZeuRjBG9VmgNPdtUaAC7wdUK4EAPiIJhiTwNShqomtYfMfFaE
	 pGom0lvvdoOGqo+eA+oPO2d9B+EWL6yyK1n7/BZLN3aGDf5svcEaZoyBcd27ASFwfS2sP
	 2DXIOhpUW/MsFnlks+d8OH9XR8jUbuzINsKkrBIXI3okdbgbrbBDcSk4aYwUdPzpCHELp
	 qviOZ7AeCqP8wpotlco0JdlkMZkQPMzUbDs8wV6M722x98udAuvMEl54vSyym3ddtbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885202;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aFN6YTflIRaFKBkMV2AXDHmxsH9CHVG7AR/oQp8Zlb8=;
	b=mhhofD9+z3HTt1W+39SoA/LpkSpBxLTlAn4rrRXH/m/ZKOiD2GHITPFlPEh80szi546F
	 cE0u2DN+D4e50tdZTFXReS22m+EzeyCCANAWcs0m7dd4LRsC0EcLYEIH9HeItFHgcpzeT
	 pQFo7fH0SJJpeQBJGefrqN3Cb6cODrSB04b1xBzR9J5oub2kFKoIluUgB+dKoYz2Q/YLc
	 EPRjaC5C0/HOGTQz+2w5DBreWRRsyZJio+ubfCj1f794Nw17r1xu2yh6DxZmkRyNIVvpl
	 1YVHeQFqVO4uv/GLWUi03FNWl62zJl/gMiByoFf0g6xde1OXCa26z1wUCG5FX4OF2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl2SicDW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87CB606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl2SicDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B7E1F00936
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885202;
	bh=aFN6YTflIRaFKBkMV2AXDHmxsH9CHVG7AR/oQp8Zlb8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Jl2SicDWqYpIL6DDveo0HH9Hc4T/75T9echmFBSzIzLc6K2d5KZ5wY2s8DcrnMgEs
	 GYXF/Y8nVqRQyodCNm2sT6tU0t5pKwFBBchaHFUUk8LZB51IFzdmlSs+WRlJEiaWz4
	 qAH/pjX3glmlo+gDfvBBpPtXIffgzeXoNz/1iSR9RxdBuBKMHMyDrbqxB/AcQtT0s9
	 Ek1Q2deAIsFbfxS8x977oVq84O5LS9k7L5XzR46fRTCgVEunCOr3jNuFOLSD9lsuWf
	 v/n2VDzU6MZhJh2w276Xcv9dviGyxcGMasLpgXCdgq3hjP8pjJBmasUEoIYmeEnrdC
	 9PC5jaKm1Rwig==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 09/12] mptcp: handle RECVERR setsockopt on the msk during fallback
Date: Thu, 10 Dec 2026 14:46:23 +0800
Message-ID: <82cf7dec6f63376d5bcd9912485ea25dccc26aa6.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

After early fallback, mptcp_setsockopt() delegates every option to the
subflow. Disabling IP_RECVERR/IPV6_RECVERR then leaves the msk bit set
and the already-spliced errors on the msk error queue: EPOLLERR stays
asserted, and a later disconnect/connect syncs the stale bit back to
the new subflow, losing the disable.

Route the RECVERR options through the mptcp path even in fallback. It
updates the msk and the single subflow, and purges both error queues.

Fixes: 4166a0722a9a ("mptcp: propagate RECVERR sockopts to subflows")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 22a00eb003af..f3fb525158d9 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -1009,6 +1009,16 @@ static int mptcp_setsockopt_sol_tcp(struct mptcp_sock *msk, int optname,
 	return ret;
 }
 
+static bool mptcp_opt_is_recverr(int level, int optname)
+{
+	if (level == SOL_IP)
+		return optname == IP_RECVERR || optname == IP_RECVERR_RFC4884;
+	if (level == SOL_IPV6)
+		return optname == IPV6_RECVERR ||
+		       optname == IPV6_RECVERR_RFC4884;
+	return false;
+}
+
 int mptcp_setsockopt(struct sock *sk, int level, int optname,
 		     sockptr_t optval, unsigned int optlen)
 {
@@ -1032,7 +1042,7 @@ int mptcp_setsockopt(struct sock *sk, int level, int optname,
 	lock_sock(sk);
 	ssk = __mptcp_tcp_fallback(msk);
 	release_sock(sk);
-	if (ssk)
+	if (ssk && !mptcp_opt_is_recverr(level, optname))
 		return tcp_setsockopt(ssk, level, optname, optval, optlen);
 
 	if (level == SOL_IP)
-- 
2.55.0

