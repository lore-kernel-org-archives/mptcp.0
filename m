Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274100;
	b=J9z+9qoBE2elmIxuBTIT9r/3giWpXxFzVuwlWKgvtgLFOHJ9JGGIARVvOzjirv9tq+ZC
	 fU+dexat6nlW6mHboh/pEc5lPYwb44+XqdhCIrnDYlhFo8/YHXVrkxEpFdlGFe9HDfVvM
	 mgkCus8Vda9GolenJ64DZhYTWOAKcRPhBglREY2Ule1Ozv8J2UFdNuHT59RPIsG4Gdz+r
	 KDDZ6u9cM0PP30Lnhf+is2x2SEq5IxNIeT0lC1ZNXC73uuGhwfg4viYxQfSDXbVkHiJqq
	 G93m/iD9dUL68ywl14i+QUXvlwbickmt732LdCs3Fno1SAkHrLN2G+yQXnlnSp3QgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274100;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yKfksTGkje+5hBMH5x7SykWkOEXaEc168z/8NvUV3uk=;
	b=FRBzqemxeS0HSNkKC0iPAoB5SMCBbrHGxCXHKVA+KX07AJEnjaEoLjCQQNk1c3n0cFwZ
	 taennlygxOwTTDxPYAcqN5A6v4L5e3xVqTqb5ABRxWM9OK22Bp3JCXndNadMnvYsPgjuD
	 6yQ4fQOmqQACMjn1IS4/KBXQJlqsPkXZH3zfSZMkpldRqeZ6wLBmvayVwLpZN9Tp+F19D
	 66771BPIeLCBPE6SlvdrCKskyp0GSUeD/dHyLFhrB+ek+oYkhj67iKrFfkjcoffxaZ+N+
	 s/vNNK04e0OWaDUiaNshDVCLtl41rynVBwiindBG4e37mnKUcPuup3NXr9jsgMEJIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPApfCsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CBB606A324;
	Mon, 14 Dec 2026 18:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPApfCsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E383B1F00936;
	Mon, 14 Dec 2026 18:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274100;
	bh=yKfksTGkje+5hBMH5x7SykWkOEXaEc168z/8NvUV3uk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kPApfCsEzwgdgb0xX9mGHyQq/vHBVYKtfYYUygtDpzK7te6/Eb9BdWIH8IA3s3vqf
	 xxtMDRaDDZRrU/y9lP1b1XWUCL2rn74zIoAEv9KKfMN1vMLByUr1/o9TNZ96tv4NVt
	 WbUqngtJEiJ5TYstVSQBW/K7UcFpqa9IwpP/ZuaH9fOU8xu93VjpmReOVr0Rp4pKgy
	 SiEo19j3YdkCnE159jLZIxdQLDPWn4n4WffkNAcdVNRJTp81Bf+SHhTWkdPrNbeJ2w
	 mhbWiRBMt+C7Jb2cFyYbKXJg83vQPJV8HMvUnJKXO/k7m5E1gJMl+CTVz1WliRgfBX
	 wTOOG/7Ygi10Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:18 +0100
Subject: [PATCH net-next 08/13] mptcp: pm: kernel: don't count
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-8-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3093; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=nDMpIbFeZaZwpj7EabUGBKDDVetKv7egxkOcR4B2S00=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLK8fOlKhOl21mNGf/8InrYU26y8rrNTYXlG968o37
 RXK/p8VOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACay7Bkjw269fbMjhMNiY99Y
 qbk7xudNO34xaEZ0/Pbf/2bE3Xmx6D7DPyO1xGdPXU4vyz6vvGeye8gSEZXWmpi8qtfXT//iFHt
 0lhkA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Josef Bacik <josef@toxicpanda.com>

local_addr_used must not be incremented for the endpoint of the initial
subflow, because __mark_subflow_endp_available() does not decrement it
for ID 0. mptcp_pm_create_subflow_or_signal_addr() tells that endpoint
by local.addr.id == msk->mpc_endpoint_id, in the loop that creates the
subflows and after it.

For an endpoint with both the signal and the subflow flag that
comparison comes too late: the part that announces the address has
replaced local.addr.id by 0 already. So the counter goes up each time
such an endpoint is removed and added again while a connection that
started from its address is alive, and never comes down. When it has
reached the number of subflow endpoints, the connection does not use any
new endpoint: after four rounds local_addr_used was 5 instead of 1, and
an endpoint added then got no subflow.

ID 0 can't be the ID of any other endpoint: look at that, after the
replacement.

This issue has been found with the help of an LLM. It has been
reproduced with the modified "delete and re-add" subtest of
mptcp_join.sh, from the next commit: without this patch, the subflow of
the ID 0 endpoint was not created again at the third round,
local_addr_used being above local_addr_max:

  # 002 delete and re-add
  [...]
  #       after re-add id 0 (3)               [FAIL] got 2:2 subflows expected 3
  [...]
  [...] subflows:2 [...] local_addr_used:4 local_addr_max:3 [...]

The check after the loop comes from commit 579a752464a6 ("mptcp: pm:
in-kernel: always mark signal+subflow endp as used"), which is in all
the stable versions having the commit below.

Fixes: 9366922adc6a ("mptcp: pm: fix ID 0 endp usage after multiple re-creations")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ Keep the original one-line comment. Commit message: 'behind it' ->
  'after it' + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/pm_kernel.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index d465524902f0..07a52a23415f 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -411,7 +411,9 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 		/* Special case for ID0: set the correct ID */
 		if (local.addr.id == msk->mpc_endpoint_id)
 			local.addr.id = 0;
-		else /* local_addr_used is not decr for ID 0 */
+
+		/* local_addr_used is not decr for ID 0 */
+		if (local.addr.id)
 			msk->pm.local_addr_used++;
 
 		nr = fill_remote_addresses_vec(msk, &local.addr, fullmesh,
@@ -432,7 +434,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 	 * case. This avoids issues later when removing the endpoint and calling
 	 * __mark_subflow_endp_available(), which expects the increment here.
 	 */
-	if (signal_and_subflow && local.addr.id != msk->mpc_endpoint_id)
+	if (signal_and_subflow && local.addr.id)
 		msk->pm.local_addr_used++;
 
 	mptcp_pm_nl_check_work_pending(msk);

-- 
2.55.0

