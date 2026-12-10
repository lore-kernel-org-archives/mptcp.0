Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872885;
	b=ks0MMC6b7K7ugoZrmdzcBLXqavGb6UsHdJwLNLTfr0R/yZZbJ3OaWfdQDLljKUqYFFsq
	 VVRC08aTfGcu9awSu6QjpaNbeRzyc3FSCGqGY2O66/TGYC8OMNWJKhVgsTR6bSDVazjoJ
	 hnZ42wvhw1NzUY0vDa9cXIXHPRO2zuUoFw1n2i6BWWbZKt5zpU3tK5VP+RMV00Ssy6TJf
	 VVpBP28srEoEiw9anC3/PEUq0iMyOu/F5QlpUejCNzKx1IZqRzpRBmIzYdVAGwb9cLABe
	 heAAHhN2u3nbMWihTTBR8+DyDoAIo8h8vOKa/4eaX1ovso4rHK7goZo76kbl2BpuXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872885;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mTSUaAbQRfZijgxBwsXm9viPJB3ZrY2NZiKKhxy6PCc=;
	b=uje8SCdX1q9vbmgSQZMZ7aOmCBXrvM7clAplhc0TBzOq7r91laCsAhZMRmEmnhtvca3b
	 G+OgLuedOCIkfZqFFIydS30eKnIHI++KnkmYR63yB+EAdnAqZv/nbrESYusGzitYd1Q+M
	 EBT8reoUufwBUh55/bNcCQsdPmHpmKODyaETlCkcaGeLI8TWD+csGLCi03hiDNsZJSwhn
	 eUpy2wNpKgZhtLfJVzFDBq0CWjJ9Xv7FBD6Os5kn5YClhqLpOIS9pYSQSE0f7g9Jl0uly
	 V/DeTFvNfM0/MH69LjkKEppVwY0ARjrCzenaCcoe5BU5L0MJ5SmoF1vbErqnTFzrjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxzDykWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8A6606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxzDykWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6031F00A04
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872885;
	bh=mTSUaAbQRfZijgxBwsXm9viPJB3ZrY2NZiKKhxy6PCc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=LxzDykWZ9LVofACAYn6e9qdgBSm27Vbu7adS/9VcgCJFr9ksWkxZEb4XrMxkttRpX
	 GP4e3zog8avYW1WEJnrzY7xRjy6fX0r4LcHWzbOLUak/ISq7NZUS76//KKfyXUm+Hz
	 dQhooWkQ14XS2woFwE52MWo8jITm13LF9S2eAaU0t+oWRw2uBeP5oNAByfCEtge/JV
	 R0iHJG7d73LErNygJxugbvt0ti/4cqaQ/wLNyPekC/KIsBzH0Ye+RdAC0fzihFetnN
	 3P1j9QTHue/6ejVvz026VetZ7uZy8L5pfr+KaQPALiypmBBKe0xav4XT3CewQ2Veom
	 vZo1TxgvcsG+Q==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 11/14] mptcp: handle RECVERR setsockopt on the msk during fallback
Date: Thu, 10 Dec 2026 11:21:04 +0800
Message-ID: <973ed6a4c9c5b5031a0b8b8db38de108d8a43bfb.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

Fixes: 61e0ad9e6b45 ("mptcp: propagate RECVERR sockopts to subflows")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 95b1749095af..4724ca186899 100644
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

