Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044073;
	b=f/wRTo8KbT2s0bBHYvGNUd5ngYdxDEET8mipUnslViDNkEyH+JX+Rp+S8s7oY1aSe1nL
	 shUkI0rsA84/XyeMuZZY7sSGjMb2/Cy7ntx3Z61+Q+yAP/VBSRhvyosWWFhf6F+0BzbxO
	 Ymtcl9SguzP+YlxqHWUAOCXIk/SXoT4Y3qgaJvrrP0oL6SC9BeHGzwv/lsCyKwEmoyigZ
	 ElmwYol+1J0HOJcGsmLqUme3l6EXywBAUGuWvWoYvJK/E+5hQD4RjjxaKMaaJnW5oQJ5g
	 GzKipMfdesyeC3qRKfAUY/1xFHTsPgP8c7h5IAtUr86WWZqm8eV/t1X8TU8OeyruUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044073;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HsLelwNcyAjd4zO6s9v5G+ZItFBaeysp2PudQ2RWPJk=;
	b=MI9ob1ejvK8+PahVHr0b4ccc+oRgrkfpeEO00Fstj6tcmg/26C8P9lqxFtuhJqiL/4m1
	 EH25YAixubzWBzvGg3+ONA1j3FO86fd8LvYtj1yVLMVuT53FRV03+KvQuyGbINdi8GPWI
	 IfzlK/imtxOMNfVNvk3CRC1iBj+WFUSNZ2VeLGN07o79uT9dpl7AQjGdcX0G6NUQoPpTw
	 hAXEVma6UKHykdHLDLVLcxbrDMBD5p/iAHomkg08y/COBtW1LSW0USKMI2Vdu4NJcNqYM
	 bhdDIU8R5wMvvXbWqi0dB54xBcy7MB24pC8jPagxroUYnzSJoLt0k7JyyJPXWP0+7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcO+gd88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63940606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcO+gd88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5841F000D9;
	Wed, 23 Dec 2026 16:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044073;
	bh=HsLelwNcyAjd4zO6s9v5G+ZItFBaeysp2PudQ2RWPJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EcO+gd88zdJB8ps4kExeyKgOFe0K8RM/y+vfimsYC+Z7nDQWlUWEZAiGJgGUucdvA
	 /3wpuBEbm/g75ctbCptYyN6U8jSXkOnJN2s0wtzY869RmvUl8zfkvlRtk19ZZ4rjkE
	 w23FpL0xwlcr95IIkP+qkFgFJG+nuy2m/JJnDPbbc25RpwJFdJkN2rZwF5iPLf4qGF
	 pzL0WXrs2G6jVDZsf+z+kdmtPQulCl9dz9DyisBju2qQY2jB1f95Ruet9LwJFIxUlx
	 7vkexISuAKLkVJrP0XsJXSYKoA2fvL7wTDR5ztbUyrSWD760H3mZYBhmR13Lwb6ZzH
	 27q+usdtaeFbg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:30 +0100
Subject: [PATCH mptcp-net v2 07/16] mptcp: keep mapping when flushing the
 join list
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-7-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2048; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9zA5SFxvlVIQdITLQU1YwXYku3AcooeEIFXY2NzqgZk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f87qlT0qo7zvVNT/rd2Gl2seLBY52vhSNKmbIzlvc
 qtTSdKzjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgImsSWdkeHqqZXFU2f/d+/z0
 8u94/792bVHZ8RMpW0y/vldXianivsfwm01I8ZHG9GPvpDlmeUjdepV2XpN/NQe371vG+AWfVk2
 eywsA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, its map_seq is only initialised when the socket is
released. But data can be received in between: if a mapping is partially
received at that time, its data sequence number is modified. The next
segment with the same DSS option is then considered as invalid, and the
subflow is reset. If the DSS option is not repeated, the next data is
handled as if it was at another position in the stream.

To fix this, do not modify a mapping in use.

This issue has been found by an AI code review agent, while reviewing
the previous commit, and confirmed with a debug patch keeping the MPTCP
socket locked in recvmsg(), and a Packetdrill script: in the meantime,
an MP_JOIN subflow is established, and the first half of a mapping is
received on it. Without this patch, the subflow was reset when receiving
the second half:

  mpj_join_list_partial_map.pkt:34: error handling packet: live packet field tcp_rst: expected: 0 (0x0) vs actual: 1 (0x1)

Fixes: 55b47ca7d808 ("mptcp: fix active subflow finalization")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue found by a review agent
---
 net/mptcp/protocol.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 7d9415937f7c..fa1e58bd89d6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1084,7 +1084,9 @@ void mptcp_data_ready(struct sock *sk, struct sock *ssk)
 
 static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
-	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
+	/* some data can already be mapped if the join has been deferred */
+	if (!mptcp_subflow_ctx(ssk)->map_valid)
+		mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
 	/* an active join is added once fully established, see options.c */
 	if (!mptcp_subflow_ctx(ssk)->request_join)

-- 
2.55.0

