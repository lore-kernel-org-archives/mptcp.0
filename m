Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655763;
	b=KiNgMTqJa1MNwXLVNeGkiKwmNuX67FmkPUifL2fqjcE/AfFcOwyT8VO5jsDJnMmPj/s3
	 ju2VAaDjTOTiI7Uq4v81pkzzVACopWLvH2Bx+0n3zivwgICma4jMgI1Tc+lx8xZs0HYgx
	 frkMs54AsdYzDF1R6U+kgYCs1mbSfvuyqhLyhHDh/oNbNbNvyAVe9hbDogQ2RL4GjoiOa
	 +UOQL8Whl6/k+A2On1rRvJNo58O9sPWxrVwQQyffU7aZVh5/U9DKxX4KUj4LHe4muC62u
	 n9VgHBwZiiU5bjjeQL/bXDUotewzs7AxWdJ/EvLLArcJxcUUDdkMxxsDNaVjyzxQvfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655763;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+1r1j7zngWC/yBvWZiUQMgskTcvaPLiRTwj7mB3/AFQ=;
	b=LdKvmduXGmW97WluIdHVAyjAgP57ivbi/MnJzNFLZIHv7NrKyYmGjdxFpbC5DIBOV+O/
	 lhojGx206gwfQ/s+y3iaC+b9qNpchKKaMnl4v1JakQJLBsz4JKb+Xzye23qAG0WXpTt2m
	 9EHao9h2ViNlJo2Y+53zNYdmkibbUH8Rabq2uOwFXDyydo0L7o3re8w4e58E8TRyNtH1b
	 xYnOr13jzPytitwLQU8B8DZ8QZyUbEtSxn2mft35hZ6uvX03RYYvpK034afvyfEL3Qp2D
	 HsIGNaGfujdHC6ICn4SC1IDeulRRgQS0gDeNbU8QGtduJsgtCFdTX4a8WfJBmWRUWVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW3Mt+nf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75E1606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW3Mt+nf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5CC01F00939;
	Wed, 30 Dec 2026 18:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655763;
	bh=+1r1j7zngWC/yBvWZiUQMgskTcvaPLiRTwj7mB3/AFQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dW3Mt+nf6/G0lKBmxJzc2NPuIAgEn9IC3AlToM7/62/NaCy8jNWadFhZb4rXGNwkG
	 SgSkki/AXKZZEAcgkwUeaf94AqZNFvjo3HJsaJX0l29AV2gSBJH8yywnsswVxJSzdX
	 bBxx0Bdbv3CC8xbz3v+Q990fc+KZsio4cSfLibJJzAJlUCUtVlraDI8bsLF04IHK5y
	 tGmTH3pD9Zve5qYHko2a7oVNKlvCuGYBpDoDYaVoLpViS/UnpyIvyFOwGUY/ewl45R
	 13Ga2vh8gOChsIHMZ+UMZLpVr8HLuV34QAHmpuwznnwhXOg0/rzfrTfayhjEegjjjD
	 JUteXtT5NT3Qg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:35 +0100
Subject: [PATCH mptcp-next v9 06/13] mptcp: pm: kernel: use endp added
 before fully estab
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-6-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=i50BqgHARDGHmZyTr1eXUXhgc8VWmxTQnomTTx9TnRw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/dnmhAaZ+lRsjyx7HWt1MCDR7PAxsc3vdk01qtZ63
 XJvpzF7RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwESktzL8r3rL4vx+3YkfyybF
 zn7K/2alU6zTC8u30YoFrD1Othud0xkZ/lS+anQyf7SicWoAs8cE00nlWipbw14e59kWcofF/Os
 sDgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an endpoint is added, the connections that are not fully
established yet are skipped: it is too early to create subflows, or to
announce addresses. But if there were no endpoints to use when such a
connection was created, they were not looked at either once it was fully
established: the new endpoint was then never used by this connection.

This state can last for a while, e.g. when a connection is opened in
advance: a client is only fully established after having received the
first DATA_ACK or ADD_ADDR. If another network interface was available
in the meantime, it was not used.

Now, the endpoints are then looked at once this happens.

This issue has been found while checking comments from AI code review
agents (Clashiko, Sashiko) about endpoints being modified before a
connection is fully established. It has been reproduced with
Packetdrill: no MP_JOIN was sent after the first data from the server:

  kernel_early_endp_add.pkt:33: error handling packet: Timed out waiting for packet

Note for the backports: this code is in pm_netlink.c in v6.6 and older,
and the type of PM is not checked there in v5.15.

Fixes: 875b76718f68 ("mptcp: create subflow or signal addr for newly added address")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -next: only for an endpoint added at the beginning of a connection,
when there were no other ones to use.
Not handled, and not new: same issue with an endpoint added between
socket() and connect(), usually a very short time.
sashiko: check the next patches before pointing at existing issues: the
possible race with a disconnect is fixed by the next one, and changing
the flags before being fully established is handled by the last one.

v9: new, for a pre-existing issue found when checking comments about
    "mptcp: pm: kernel: skip not fully established msk".
---
 net/mptcp/pm_kernel.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 76f07a510dc7..427c5867df62 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1000,6 +1000,20 @@ static bool mptcp_pm_kernel_get_priority(struct mptcp_sock *msk,
 	return backup;
 }
 
+/* The endpoints will only be looked at once fully established */
+static bool mptcp_pm_nl_too_early(struct mptcp_sock *msk)
+{
+	bool too_early;
+
+	spin_lock_bh(&msk->pm.lock);
+	too_early = !READ_ONCE(msk->fully_established);
+	if (too_early)
+		WRITE_ONCE(msk->pm.work_pending, true);
+	spin_unlock_bh(&msk->pm.lock);
+
+	return too_early;
+}
+
 static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 					       struct mptcp_addr_info *addr)
 {
@@ -1010,8 +1024,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		struct mptcp_addr_info mpc_addr;
 
-		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		if (mptcp_pm_is_userspace(msk) || __mptcp_check_fallback(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
@@ -1019,11 +1032,15 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		mpc_addr.port = 0; /* entries for ID0 don't have a port */
 
 		lock_sock(sk);
+		if (mptcp_pm_nl_too_early(msk))
+			goto unlock;
+
 		spin_lock_bh(&msk->pm.lock);
 		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
 			msk->mpc_endpoint_id = addr->id;
 		mptcp_pm_create_subflow_or_signal_addr(msk);
 		spin_unlock_bh(&msk->pm.lock);
+unlock:
 		release_sock(sk);
 
 next:

-- 
2.55.0

