Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420710;
	b=U4d7f4P7xaOtioqnB74OREZsbS6idmlclWB+zM+t/F7JY7F4ff3Bi21Q/ioPRGAVx4l/
	 0DzaNphL9ORAYzMQoBZs6w/5Ap6yZGhTVk387gfv2pcgji6GYTc4faci1uwj9ZrVOz2sT
	 8+T4wlhWep/MAWKBnff19VuZuANoA+TpOcFXCM3ypi/g5vxj0lfiidEw4dcwuX2OlcY4E
	 +ypjapqQYcHVoTIYh84XQn+LAIr2f4mmlk4ZNTCDyYQ5r5cKsnEIiEKBfkJ4FJpU6Umf/
	 /+xMoktcl73toqrNp4NVYScLTfNdmpCSYJBrElWYOl+NdXbeiVCcXX5qU0AB87DllZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420710;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B3As8HDg5QUNU7oC8xi2KgBi3VbA/SVV3dxBgp8OeIo=;
	b=dnC5zt1j/lOfBOk/Mpmucx0Iu4b2K//9Cu0tmCC/DiXBvxXkwn9gc6vUKvmReu6ocKHs
	 rce8YPGRMDzkpR1HyljiJHwV65oJ/JWfXw3DWCAAq9C0Kr1ChjqJundqM4s0Ln/iBcR2i
	 zvA19bt6N56Xf770fsJsWZtm9DJVDFDLoyo45hyzt3xOLgf2MF/RlxTr0TZQAmbw0nP27
	 MjHXshMOqnp8UE5Lz3qghsHEoKGLYbvqYh5EMBi86fWCcSwyFeD8uflaQSiIh6C63STYQ
	 1Vdys2eCCcZ8dtdoRpYdob+5iSus5bjj+j9i3lC2vsfiqBIR9mpe7QettTVUHrQCPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laJYZA9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A00606A32D;
	Fri,  4 Dec 2026 21:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laJYZA9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D41E61F00A13;
	Fri,  4 Dec 2026 21:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420710;
	bh=B3As8HDg5QUNU7oC8xi2KgBi3VbA/SVV3dxBgp8OeIo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=laJYZA9UhpsHvf3tW28jBQ/oq0AzCS23WB8UhLiUrXFOyO7nKAxsuzQSLNWNqDDzC
	 I4hy/133MXk80vDRGfN+JSzZ3HLMmnBouDC6MXK2ttnv+xnM0/36/PyE7aooFx3dmq
	 +SKpxpgiqyZ6/Ei0jM4dtDIDmEpxLaCPcInLR2mhTvfkhJuZ1zsftPyEh8htQdvVAX
	 Wd13+QVQ8rExPZqujohl5ETvEi7+TOK1/4PzBxT0NyqtsesJfDdKgkuLbAxJ89jCNh
	 aP/FlkzWsEWs9dBDa89AlvX7c95DcbAI/BcCJn6Nq1DSAnMKeLp7KDK4u/MtpCPPU6
	 d05ZxnjUmiZLw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 04 Dec 2026 22:44:36 +0100
Subject: [PATCH net-next 04/10] mptcp: pm: keep an RM_ADDR when computing
 the MSS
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
Message-Id: <20261204-net-next-mptcp-misc-feat-7-5-v1-4-1449de51adae@kernel.org>
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
In-Reply-To: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Yonglong Li <liyonglong@chinatelecom.cn>, Shuah Khan <shuah@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4024; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=tBXfnvNd8kfxlEdeWXbp7pEWazpGyeVGT3s+rGnaITY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKFTQKD+LPspnJn8le/2PD7sFJGtp4O+xThF3aT9T00E
 pL+KOV2lLIwiHExyIopski3RebPfF7FW+LlZwEzh5UJZAgDF6cATOQ3KyPDsjtZ+gfLsh7IX6zP
 VazI6Zz+uF766Eul7QzC7YfdPSOmM/yPd8//JLIwNCZvbdTb3ecvz9gxUSvhvNgv1llpx66KXbn
 NCAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

tcp_current_mss() calls mptcp_established_options() without skb, to
know the size of the options. A pending RM_ADDR was then taken: its
signal bit was cleared, and RmAddrTx was incremented, but it was not
sent. The peer then never learnt that the address was not valid any
more. An ADD_ADDR is not affected: it is only sent with a pure ACK.

Without skb, only reserve the size of the RM_ADDR, and keep it pending
for the packet that will be sent.

This issue has been reported by Clashiko, while reviewing commit
"mptcp: pm: don't drop an RM_ADDR because of an ADD_ADDR", and
confirmed with a script: data was sent while the RM_ADDR was pending.
RmAddrTx was then 1 on the sender, but RmAddr 0 on the receiver.

Fixes: 5cb104ae55e9 ("mptcp: add the outgoing RM_ADDR support")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/options.c  | 12 +++++++++---
 net/mptcp/pm.c       |  8 ++++++--
 net/mptcp/protocol.h |  3 ++-
 3 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 617358ff7f99..3b10884526b0 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -762,7 +762,8 @@ static bool mptcp_established_options_add_addr(struct sock *sk,
 	return true;
 }
 
-static bool mptcp_established_options_rm_addr(struct sock *sk, int *size,
+static bool mptcp_established_options_rm_addr(struct sock *sk,
+					      struct sk_buff *skb, int *size,
 					      unsigned int remaining,
 					      struct mptcp_out_options *opts)
 {
@@ -772,9 +773,13 @@ static bool mptcp_established_options_rm_addr(struct sock *sk, int *size,
 	int i;
 
 	if (!mptcp_pm_should_rm_signal(msk) ||
-	    !(mptcp_pm_rm_addr_signal(msk, remaining, &rm_list, size)))
+	    !(mptcp_pm_rm_addr_signal(msk, remaining, &rm_list, size, !skb)))
 		return false;
 
+	/* without skb, only the size is needed: keep it for the next packet */
+	if (!skb)
+		return true;
+
 	opts->suboptions |= OPTION_MPTCP_RM_ADDR;
 	opts->rm_list = rm_list;
 
@@ -933,7 +938,8 @@ int mptcp_established_options(struct sock *sk, struct sk_buff *skb,
 		total_size += opt_size;
 		remaining -= opt_size;
 		ret = true;
-	} else if (mptcp_established_options_rm_addr(sk, &opt_size, remaining, opts)) {
+	} else if (mptcp_established_options_rm_addr(sk, skb, &opt_size,
+						     remaining, opts)) {
 		total_size += opt_size;
 		remaining -= opt_size;
 		ret = true;
diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index f12a8bfbb2a9..1d114e3b3284 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1016,7 +1016,8 @@ static int mptcp_rm_addr_len(const struct mptcp_rm_list *rm_list)
 }
 
 bool mptcp_pm_rm_addr_signal(struct mptcp_sock *msk, unsigned int remaining,
-			     struct mptcp_rm_list *rm_list, int *size)
+			     struct mptcp_rm_list *rm_list, int *size,
+			     bool size_only)
 {
 	int ret = false, len;
 	u8 rm_addr;
@@ -1037,9 +1038,12 @@ bool mptcp_pm_rm_addr_signal(struct mptcp_sock *msk, unsigned int remaining,
 		goto out_unlock;
 
 	*size = len;
+	ret = true;
+	if (size_only)
+		goto out_unlock;
+
 	*rm_list = msk->pm.rm_list_tx;
 	WRITE_ONCE(msk->pm.addr_signal, rm_addr);
-	ret = true;
 
 out_unlock:
 	spin_unlock_bh(&msk->pm.lock);
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7644651f01a8..255b2e761f7d 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1243,7 +1243,8 @@ bool mptcp_pm_add_addr_signal(struct mptcp_sock *msk, int *size, int remaining,
 			      struct mptcp_addr_info *addr, bool *echo,
 			      bool *drop_ts);
 bool mptcp_pm_rm_addr_signal(struct mptcp_sock *msk, unsigned int remaining,
-			     struct mptcp_rm_list *rm_list, int *len);
+			     struct mptcp_rm_list *rm_list, int *len,
+			     bool size_only);
 int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc);
 int mptcp_pm_nl_get_local_id(struct mptcp_sock *msk,
 			     struct mptcp_pm_addr_entry *skc);

-- 
2.55.0

