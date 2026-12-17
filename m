Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505721;
	b=raMgR2a01vEEsH+CgNcD5I2Go9EE9VczElzm4xqLTzBOsrIJqFE3sIDiD6rZg2pCCiZJ
	 tqzooMA+k7pua2tC4PUjBn8y29NC6omOrMOS65qhB2IH/ye3hxdMO62nYTbu4JWDeLerZ
	 jg8mQxqmV4lo57arhV+CWXgjloXQEV4PyRRjWpNUO23MqKEgnCvCwCkMrXR7G1F4pS/+B
	 KiRWj8T6ENfhWiYgSSwMeldxSmDgl2kmfmywTpf4DxRSTHz3cYgivMdux51iVLKII3qcV
	 Lm4U/bw0h8o3Ir+XdcODlBcGagIB6r0oVyed3PtHkFeC/BgXLdNbyDP5+4yWhbMRy7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505721;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HWgF4m5Ujp4KLi+5YFSMHJA2o8MM1swX1oV6y6MGmT0=;
	b=AaMUJ6l+ksv7XSNYlwJSk8N3n/EKtbKTRKyhsunApsrLtqqC0MVEzjl/1FsyPStT07pr
	 0AIVwyQo5Z22V/RGTpfOF7wLGAEbRPr/5yyb1jTgJCedmHUo6SW6hgrKplhsJx5qlw15Z
	 OVv9Lo2shH7y2k163c2ou3ZFTgcaLlyFxInJkvcGwcnafiSmYMqwb+EuUuHiupe4uE3pK
	 YZpy+jkelCOxsjrFtG95G7F5sVXTttRnEi4N0y9NXeYnfoqEQxrOl6PO0rtvW7c46++72
	 GPcghuMLukpJyoLH/Wks+rPWSx0R6sMWvHqE9cvkZQDMeuMe/5IEk6Ab+fScDtVphjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJDXPjje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAEF606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJDXPjje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C671F01564;
	Thu, 17 Dec 2026 11:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505721;
	bh=HWgF4m5Ujp4KLi+5YFSMHJA2o8MM1swX1oV6y6MGmT0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YJDXPjjeH8hr2iUeuQjj1fmFsaMIL5cxXxrmDWrG4ih/sbbaCNSkfm2Nsh8Np4nfV
	 t2I43gUVy5a+YFMd3l3dSSoRPP1H+McBEwKnoJWgG9dGdrvSW7ClxrzE5HQ3Eo7Qsu
	 9PQWA9NqbGmAUnUtp4DX58o7jL2okgi6HNRoGjH8ebC3UEVvXiDgF9R1cqwSFPhz4l
	 RMNLFRq9hZy8+4K9GnBaGIs/iwfDBQp6RSWU2XtADDhf/LfUgeORCfZzDe4Xyqt1jJ
	 Wun1bC7obvsg02j6oF7No5g9uvxLq3zJbTNY0C0LeaQyzGpPECDF1YjVyQ63KhPr+W
	 v0nAntXpyjhHg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 17 Dec 2026 12:08:25 +0100
Subject: [PATCH mptcp-next v4 1/6] mptcp: no longer fully_established after
 a fallback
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
Message-Id: <20261217-mptcp-reset-mpj-early-v4-1-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2385; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=lxXk1oYDlf0MM5oWER5lAqDjDxeZm+ZzQ84BZyYnay8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVD21WkvrXVPbgNauj0783dyziDmdMbKjLf8vh9kl1b
 225yneBjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInw3GBkeBH/8O6saQZMO84y
 Bds/UI3VWJW1PvLSEYaJpzlfiDeFZDD898t7/4/z2KHS1TqVN2dOELqbWX1An///Jg1u61s6RoW
 7eQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a fallback is done, the MPTCP_FALLBACK_DONE bit is set, which is
protected by the fallback lock. That's good, but while at it, the msk
fully established state can also be reset, to easily prevent some
operations.

This is mainly an optimisation to bail early in some situations: with
the PM, or when receiving an MP_JOIN. This is not a protection that
requires locks to avoid races: the fallback lock and other variables are
there for that.

Some effects are visible after a fallback: the userspace PM now gets
-ENOTCONN when creating a subflow, instead of sending a SYN + MP_JOIN
failing later, and the MP_JOIN subflows still being established are now
rejected with a counter: MPJoinNotEstablished, with MPTCP_RST_EMPTCP as
reset reason, on the active side, and MPJoinRejected on the passive
side.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v4: mention the visible effects, and update two comments. (Clashiko)
---
 net/mptcp/protocol.c | 3 ++-
 net/mptcp/subflow.c  | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..963e4b842cd6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
@@ -4321,7 +4322,7 @@ bool mptcp_finish_join(struct sock *ssk)
 
 	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
 
-	/* mptcp socket already closing? */
+	/* mptcp socket already closing, or after a fallback? */
 	if (!mptcp_is_fully_established(parent)) {
 		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
 		subflow->reset_reason = MPTCP_RST_EMPTCP;
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 85695fe00cc3..12326aae75f8 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1731,7 +1731,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
 	u32 remote_token;
 	int addrlen;
 
-	/* The userspace PM sent the request too early? */
+	/* Too early, e.g. from the userspace PM, or after a fallback? */
 	if (!mptcp_is_fully_established(sk))
 		goto err_out;
 

-- 
2.55.0

