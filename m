Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819376;
	b=4FEtWHBl5bdu/jubJLdZx+3+HiTmN1/4Q1o5mpyLa1z4nxtz6lQ0hntbhggUckkXZ55Y
	 OR6OOiRVhSyez+zBbixJutybG6UrPAuZEaYQ/NWmYJYG6ta0uoqRMQexCT3ryQ2RPXHgh
	 qGTVXQ+2dEzk8QyduTVyWr34UGgDU+lqnSHBZ/JcoPnWtCGeRe7USXbQakKvqO1dJiIML
	 dbp7K+eHi11HOv4r9hJEsdpNFdJ5uSGzg+WWDHd9CWwkEYtnejzExE/ibfiEMD/swjFLC
	 lI1RPPdiufDwDnDCPtOYL3jw21wIYSWSI+3NQf4mmix2UYiUKeRs/gfFzsZZ9HDRakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819376;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zZT2ExQO4oihO0ENiszhpGJSVgrCkxFEBISe2K2f4Jo=;
	b=sHt22UGyW0R7rSILRqXK8zoH5sUcUnn+q4B/dU4r/E+knuzFH501XZ763V530g6mmpAL
	 MAZtzgG3/A/ofkdIYGouLRoGkerJtGELeD61OKGJw/y0HR7cCJNKdePF4wyL/fW678/9I
	 7Oebqekbo9bY1Fk7UWnuxQMQptyDIid6KMWc4+7rXKm+TbZK9KGSmOH7UCmEOfMKvS3j5
	 oSFh3L4psWMJYMCUFtQZq2Cxu9rWgKzM+/GsM1FI9vNjH3BFeQPwSOy1swzDL4kVVUoDk
	 NQqaw4WJmfXLbBWJtNEpeIdWgJi+8sds+s7wHCDQTVk42jfs4E7TnU+LasR7AOnShGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcjBYBqs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54531606A32F;
	Wed,  9 Dec 2026 12:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcjBYBqs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06E01F0092B;
	Wed,  9 Dec 2026 12:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819376;
	bh=zZT2ExQO4oihO0ENiszhpGJSVgrCkxFEBISe2K2f4Jo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FcjBYBqsX9kHSEITlKy9x50uyBESWBjqvkecdZ6TNtqqS4twdCDwm5utmRTZzgjIH
	 0VO886VyJ2MA9Fxss6cO0WWsJFJM2hxVKbS31B1ImZtjjA8Rd+52yKVRZkIGwezNqb
	 Df9+nE+afPktLI27XmVpleaZP8WReCHlI/9Urr49taFVbc+IMhBsCJaqiuVSCGcqxh
	 jWl4/RQVLYJ/WDrxU/5FO2QGiWpllVPAOyXMhA3dDqaJhMtFRj4N/fkc+R2w1wS2zQ
	 9BO8I5UtrwUmQz5/5Ipxw2xrNtqs58dM2l3eexlqf8HD3ui9obu817LBZ6l3q84wqn
	 2iky7id/A/+4Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:50 +0100
Subject: [PATCH net 4/9] mptcp: drop non-MP_JOIN cookie ACKs on PM
 listeners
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-4-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3473; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=e53i61orBFU/24XpcUN0vo/bEJSSDEvirCv6TPaVaLc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPWeG2605+et07UIuidqv31IOXr0TcIBVseLsofSEf
 5tEFkZ+6ChlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIXldGhhO2Ny+t2hZjvPnj
 4y+TmH5mRQdyzei9pM6dw328WOF1lxMjw7s50RHb1+9/mSHPmJT04Pw3RakjRtNPCp5U4HZMup6
 +gQcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Chris Mason <mason@kernel.org>

With SYN cookies enabled, a port-based MPTCP signal endpoint can stop
accepting new subflows until it is deleted.

Nobody calls accept() on the listener that the in-kernel path manager
opens for such an endpoint, so it must create only MP_JOIN subflows,
which never enter the accept queue. The listener is marked pm_listener,
and since commit 3d041393ea8c ("mptcp: prevent MPC handshake on
port-based signal endpoints") subflow_check_req() refuses a SYN with no
MP_JOIN option on it. But a SYN cookie does not record the MPTCP option
of the SYN, so mptcp_subflow_init_cookie_req() picks the kind of child
from the options of the ACK, without looking at pm_listener:

    ACK with a valid cookie and no MP_JOIN option
      creates a plain TCP child, or an MPTCP one if it has MP_CAPABLE
        which stays on the accept queue until the endpoint is deleted
          once the queue is full, the listener drops MP_JOIN SYNs too

These children also hold a reference on the netns: since commit
724ee40d2dda ("mptcp: pm: don't let listeners pin their netns"), they
are what keeps it alive for ever once its last process is gone, unless
somebody deletes the endpoint, as noted by Clashiko on that commit.

The fix used here is to refuse an ACK with no MP_JOIN option on such a
listener in mptcp_subflow_init_cookie_req(), so that the request sock is
freed and the ACK is dropped.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a client sent 1025 ACKs with valid SYN cookies and no MP_JOIN to the
listener of such an endpoint. Without this patch, its accept queue
stayed full, and another client could not create its additional subflow,
even 130 seconds later:

  TCP: request_sock_subflow_v4: Possible SYN flooding on port 10.9.0.2:6666. Sending cookies.
  [...]
  C2         4.007  [130 s after C1 has gone] RESULT: subflows established 1, in SYN_SENT 1, the service works
  --- V, after that try of C2
      listener 10.9.0.2:6666 Recv-Q 1025 Send-Q 1024

With the same reproducer, adapted to delete the namespace of the
listener after a few of these ACKs, this namespace was not freed:

  srv: listener of the endpoint: Recv-Q 4
  srv: deleted, then NOT taken down after 60 s

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment, the details are in the commit message. Commit
  message: how the issue was found, its symptoms, and the netns pinned
  by the queued children. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/subflow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3c2aff563575..7e0534d91f0e 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -315,6 +315,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
+
+	/* PM listeners only take MP_JOIN, like in subflow_check_req() */
+	if (unlikely(listener->pm_listener) && !opt_mp_join)
+		return subflow_reset_req_endp(req, skb);
+
 	if (opt_mp_capable && listener->request_mptcp) {
 		if (mp_opt.sndr_key == 0)
 			return -EINVAL;

-- 
2.55.0

