Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586937;
	b=m0UQU/VCRfu6eoFidnudBAqjRoZHZkK3Tkt9HM0EGeC6zGlQwbYz9fbba0WIiRoaNR8r
	 Icci8Dp5AjnYal6Wv1HFU+LipPOOsCgtY+bU7ffM8fBDBOfDPJa6XfbmcblnvsCW/5C3m
	 A81mJB1UehHGrwUkDUfl2SHM9bGCY4oMy9Ayt4iJQj5MXpuiYQIEafYLhxwBlSW7cCmcw
	 0DVAMh9eYIlSbv6FOBVfwmKuRPI4MKqxtSQE5XO0e0IkSNkGe7ITws4iG5fa0FbYGxDN9
	 k8P0HrKozLpGzeR1CB/zbXQ9drP3IkVc7IKC4hD5lRwqgvEZfpdVCGeava461a9MrYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586937;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TCTQThOImWIaF9I8q4FLXNrij1HGPRdl80MpMDJMDzs=;
	b=179OnfefKtXdxu0VeRFmTlLUaUSGz94TP68d1nXFvSozNL98PL+rSmiqmH0bGm83oBMh
	 xFgVKWdJvi3tTlKD5lHytTPU9oeV0dTxyIKN9US/dnGhOPb2KK7xOHTWAtwUiQ0VDpk1m
	 aLRQMfWbY1yCjvzGF+7Dv11GAriI7L9mcn+OOTyMklx42FdZnce/g38DrMzn3KYAPYHaO
	 GJClkWv71BKoSKYePtMSC2W8fkbGulV4IjX98SCkqYDAfkuRtOIKOzUbOSF1hgTRJONu6
	 /vad4G+ULPKNV/x6JWoj5ZG2d4zUPq2L3Thgnh2psEPUhCgAviMmsM9ep6a42oDA1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpiE57gY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86030606A31F;
	Tue, 29 Dec 2026 23:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpiE57gY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217FA1F000D9;
	Tue, 29 Dec 2026 23:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586937;
	bh=TCTQThOImWIaF9I8q4FLXNrij1HGPRdl80MpMDJMDzs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GpiE57gYx5VLlEAmqsANUcxksVaOu+CI0NmGMi7GJgbo9/iEzVArnuVcFs5tqoITY
	 H7AJEBHwextRfigAwgRLuKSZf9iQyLfkj3hryQ9IYB47CXuY2EYe0D+DuxjiNAVLO0
	 1VBKdjJRtIJsvR2WwMebuLSJHIVylG2foSyz8+9JscjkpfhYvW5Q9zy7AjovFMJECa
	 Bxlzn9C8427hFnNB7kUYscXJddGm9WS/cGlmVnGzy8IXJ6trFPhs0U3GQIY5HLaG5p
	 haDL9vZL/ydOuIWnCSgJCq9zkp1JT3fkeiyCYh/LZnV5VE97NlQht4658e0Q2jlWwB
	 +D+KkoNrWVMBA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:17 +0100
Subject: [PATCH net 09/11] mptcp: pm: userspace: don't set accept_subflow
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-9-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2075; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=iMIv6XlGOWF1lPi60svYnqtCSzddH2QykpNeifbhRM0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnKQqXnpJCm3UeskTfTaF09+F6xHXW+m5KX7Nv95qr
 L70YOmcjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgImIqjH8d2hlfnjCt1lAesOR
 yzquMptCIsvtU3fzh+6/JzFL3HRqKcN/pwrt20+ME+vdTrfVbb/NKlW+9erBUENv3S3PuXR6Fnh
 yAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

accept_subflow is only for the in-kernel PM: with the userspace one, the
MP_JOINs are only accepted when a daemon is listening to the MPTCP
events. But it was also set with the userspace PM, when a new subflow
could not be created via Netlink.

Without such a daemon, and with SYN cookies, the next MP_JOIN requests
were then no longer refused when receiving the SYN: a SYN-ACK was sent,
and they were only refused when receiving the third ACK.

This issue was found by AI code review agents (Clashiko and Sashiko),
while reviewing another patch about these creations. It has been
reproduced with a Packetdrill script: a SYN-ACK was sent after a failed
creation, but not before.

Note for the backports: the WARN_ON_ONCE() has been added in v7.3, by
commit e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on
extra_subflows underflow"), and the names were different before commit
c5273f6ca166 ("mptcp: pm: rename 'subflows' to 'extra_subflows'"), in
v6.18: simply add the new condition at the end.

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: "mptcp: pm: take pm->lock in mptcp_pm_data_reset()" is going to be
sent to net-next later: accept_subflow is reset without the PM lock when
the socket is disconnected, this is not new.
---
 net/mptcp/protocol.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 64a186438c62..724dd670bbeb 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1296,7 +1296,8 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
 	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
+	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
+	    mptcp_pm_is_kernel(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }
 

-- 
2.55.0

