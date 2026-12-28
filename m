Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485996;
	b=hp5qRSYx9frwUnTXwv3KCVp0QkYfvaVo/DLataaAICixWqIwzmhJS2Euvjs4z2nAdICI
	 scyCHuX40we+MWCb6I7MoByi8mvuyaWQuMgTqohFsWCNehOoEwVukDiDcwWD/AkXcKbTw
	 2n92SNiu7l33yAoYEpjbJ+BFNPWlGwyaohQvolc3/GkCnPDtSvT0084MwXhPPmMXMi+sz
	 ogWtv5JxD2r3rNLiZIj4TufisyaTIOsqhwuZTMT648Led+f+OCYmaHZcP2kNoqjNA7nb5
	 dliVu3ZwomohSAhFokK7Cd9dXxCTLxBHIH7g3phKtrSzQc/dWOqLQaWTO06paw9+mIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485996;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ql535BKaUOV/ZjutI+M9lOhT5vUdFaAY/u6tTzTl02E=;
	b=ZzBKCw/pyUnIT1skOF9BvYzZYAQiX69hdpY7tklYrwGKPcQ0duWgmLYkzZLipuZyGDWu
	 Qi+qo2uAdJWzSCmE7+2Wqthqw6vG+XGg525+ZOpktyH+bUftu3uTF/alV7yURqxmEibT6
	 CnM2fBDNJYZA+2YBHhC5w3taQbZ8qQlk1hfZowAG6hGBp1lEhQcVtJ7rnS8vghqknvVCI
	 MU9RktB8dkne1co4ESZ78hNrU/Oa6H3OHhOA0LdpS+ejxwLpBApjqXWrGEkTXIIcBsGgE
	 PBnzI1x7rhNZe/bfa0vdWmRMPxS/WIChVFLHdVoIPsbmltC4Nl+Dq/OdIiyxSu7Fi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQp9ZGY3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBAA606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQp9ZGY3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F551F000DA;
	Mon, 28 Dec 2026 19:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485996;
	bh=Ql535BKaUOV/ZjutI+M9lOhT5vUdFaAY/u6tTzTl02E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TQp9ZGY3K8SoO0cvmrLUDlhFF+A8veqRYRQpHLeBKCSw2zhghptELxxm6RfT5z7EI
	 CHIIPB+hRWCJ3hx1UhRIB/r5lUW8Dpufbn0ujZtt4qO5stz6u5D2RgK/DMcS3LEfMI
	 XYV5jAeQdCo9Ahly06DdvuwI0mBFpOkZcBYc8GZs5YrISuMVIIKrpW0ojh56Jufzts
	 IjIHqKV2u9pBfe1VAqBeByvokSKO6+s9LJn2FUVDbnVcQlue3vRqEgvVF5PaO/nfec
	 aTyNyc0ISf54ihj9WzJgAUDD8dpE004j8AsOGUY9knxsOgK1Fn2AHqAln9dDP6WQgS
	 GdteAtuvdvJEg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:55 +0100
Subject: [PATCH mptcp-net v4 13/19] mptcp: pm: userspace: don't set
 accept_subflow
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-13-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2116; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=OqVgH9wCOZK9WZ2dV1a/+wx2VKXdW1e8HXrLVN0j1Lk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt/SKZXO3nD7afxc90jr0/Pq91627cy012GaV3x4p
 uWM9dsvdJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkQi0jw3PfFcm9KxI/1r+X
 eLvoIOdShsOz5jxQvric9Unhx/lOsxYx/K8yvVX3bEbiw9vp+ls+KMlKsB9SenGzYfnxW/dM9OU
 utDECAA==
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
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3: new, for an issue spotted by Clashiko and Sashiko

Note (Clashiko): accept_subflow is reset without the PM lock when the
socket is disconnected. This is not new, and handled by a patch for
mptcp-next: "mptcp: pm: take pm->lock in mptcp_pm_data_reset()".
---
 net/mptcp/protocol.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..085aa0018222 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1293,7 +1293,8 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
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

