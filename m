Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134480;
	b=TybcI8MIhU24DTflywwVL9P3m3D5l5MEj0iSvODDi4qlbOX1bq4JuLMiuWQpVgXbckAx
	 hKfGeFrq8XQDp6XizQcssa4ZBeiOMHn6LhcUrEZCUoI0kKWeetMhklxZkFz1aLQl8xzLY
	 ZmnYR2TqECs1VnwO7vopAYpKas0SAv93KtOkl2jbySpFhAUqWJ6vAuwRMNAD5oaaioI28
	 F6dHNJyamUuKkXpRHsNmGGITY2qx0rMHxq+C9ArrMs6+EVl/iY6g9umQESZ7OWw2KajbQ
	 a06w4+sz/GxUS3EHZhfwUUFn+qnOq++E4+tQjqU9f8wYO1aGbc+fbxXe39hIB74zEDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134480;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nEaP82Hs1aiFlVnCNtuVKK0qAOnFIjdaU0H0N1EgPc0=;
	b=q3WaH7/zr571eCnyS2zKXoFCTOPDkWl7SHKn0/N6vH0PbUdmDJ6UrCtv9uawE10VM88A
	 ySl6pYZprAob1WZXXeoq06xIH3ITSsOR/AlGmc1f15rHx8IlbPpjascCSEK9sY6/l8pb6
	 MpPuYqUYxNrdsbz2CjI9LDFNvRKL0scDGdcGN4xB9PMVnPNTZDcVCBNsQPguUAocEtrjG
	 0SbcOJY2ZMu+IAVOs2dUd6naldNCna1o6YIGN0YlMsi9eO88FcGt4hgwBenhflY3HZcYK
	 blX8iRxE3NLOvC50+3PSlJaDxWJR9ycreCJY73TCfH20jPkRT4Hyghc31K1afo0fkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gqq/BXxg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3B2606A327;
	Thu, 24 Dec 2026 17:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqq/BXxg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE75D1F000D9;
	Thu, 24 Dec 2026 17:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134480;
	bh=nEaP82Hs1aiFlVnCNtuVKK0qAOnFIjdaU0H0N1EgPc0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gqq/BXxgn4uIVc3DQImxfBRQSJcBcfktyb/I0mF9SnfjCBklCYTqjaLvV4RlBQ7Gh
	 3Hp3iSQ1vAn7kiuzEHSTJ75kpigtZlp7/bN2WdiWRDjt/V1AKelluRKHBBqplS8DMj
	 n24plEekYjPUob8eMwMJGjKhQ5NBfY29FWmjGkILBv718PJMTpEiCVvLc8mC6trYo5
	 5vxakgfY/H1wnKLTGfgfDwdCt5xHwXcF3nAyD5RePSvn+4d6bXOjpKlLdEt+qLatGs
	 X0TZV+w8BgaQU80kC5KQqSjPabFblfknKfgMloxjQzCqushOCvZLxN0A4sOLtQGM+6
	 SrBsrQFzF3wdg==
Subject:
 Re: [PATCH net v6 4/4] mptcp: reject token 0 in mptcp_token_get_sock()
From: netdev-bot+sashiko@kernel.org
To: 2122295973@qq.com
Cc: matttbe@kernel.org, mptcp@lists.linux.dev, netdev@vger.kernel.org,
 martineau@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 17:47:59 +0000
Message-ID: <179813447936.179043.1162354954639424332@kernel.org>
In-Reply-To: <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com>
References: <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The token 0 guard was added to the wrong function.
- [Medium] mptcp: mptcp_token_exists() returns NULL and inverts token 0
  check
- [Low] The changelog does not match the tree this patch applies to.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the new
  guard makes it explicit: mptcp_token_exists(0) returns false, and its…

--

mptcp: reject token 0 in mptcp_token_get_sock()

This patch aims to make mptcp_token_get_sock() reject token 0, which is never
assigned to a connection but is the value left in a torn down msk. The stated
goal is to stop an MP_JOIN SYN carrying token 0 from matching a dying or
half-initialised msk.

> It is, however, the value mptcp_token_destroy() stores into a socket that
> is being torn down, and the value a freshly allocated msk holds until it
> is hashed.  Both validations in mptcp_token_get_sock() compare the socket's
> token with the requested one, so for a request for token 0 they cannot tell
> a match apart from a socket whose token has just been cleared.

[Severity: Low]
Does this description match the tree the patch applies to?

The earlier patch in this series, "mptcp: drop sockets that are not on the
token chain after the reference", already added an unhashed test to the second
validation in net/mptcp/token.c:mptcp_token_get_sock():

		if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
		    READ_ONCE(msk->token) != token ||
		    !net_eq(sock_net(sk), net)) {

mptcp_token_destroy() unhashes the msk before it sets the token to 0, so in
program order that test already rejects a torn down msk. It also rejects a new
msk that is not hashed yet.

The part about a freshly allocated msk holding token 0 "until it is hashed"
also looks wrong for passive opens. In net/mptcp/protocol.c,
mptcp_sk_clone_init() stores the token before hashing the msk:

	WRITE_ONCE(msk->token, subflow_req->token);
	...
	if (!mptcp_token_accept(subflow_req, msk)) {

Could the changelog mention the existing check, and then either present this
patch as hardening on top of it or describe the sequence that still fails?
One candidate is the store ordering in mptcp_token_destroy() on weakly ordered
CPUs.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 0c19a93015059..9c81a50a9d617 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -263,6 +263,10 @@ bool mptcp_token_exists(u32 token)
>  	struct mptcp_sock *msk;
>  	struct sock *sk;
>  
> +	/* Token 0 is never assigned, but is what a torn down socket holds. */
> +	if (!token)
> +		return NULL;
> +

[Severity: Medium]
mptcp_token_exists() returns bool, so why does this return NULL? It is
valid C and quietly converts to false, but it suggests the hunk was
written for mptcp_token_get_sock(), which returns a pointer and is the
function named in the subject.

The resulting value also looks wrong for this function. The only caller,
the syncookie MP_CAPABLE branch of subflow_check_req(), reads false as
"this token is free to use":

	if (mptcp_token_exists(subflow_req->token)) {
		if (retries-- > 0)
			goto again;
		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
	} else {
		subflow_req->mp_capable = 1;
	}

__token_bucket_busy() says the opposite and always treats token 0 as
busy. If the random local_key hashes to token 0 while syncookies are
active, the SYN-ACK advertises that key without a retry. On the final
ACK, mptcp_subflow_init_cookie_req() calls mptcp_token_new_request(),
which returns -EBUSY, and cookie_tcp_reqsk_alloc() then frees the
request and the handshake is dropped.

The bucket walk would normally have returned false for token 0 before
this patch too, so the runtime problem is not really new, but the added
check now hardcodes that answer. It is also rare, about 1 in 2^32 per
key generated on this path, and the peer does not choose local_key.

Should the NULL return move to mptcp_token_get_sock()? If you also want
a zero check in mptcp_token_exists(), could it return true instead, so
that subflow_check_req() generates a new key?

[Severity: High]
Was this hunk meant to go into mptcp_token_get_sock()? The subject and
changelog name that function, but the check landed in mptcp_token_exists(),
which returns bool.

mptcp_token_get_sock() still has no check for token 0 and goes straight to the
bucket walk:

	rcu_read_lock();
	bucket = token_bucket(token);

That leaves the path from the changelog unchanged when a peer sends an MP_JOIN
SYN with token 0:

subflow_check_req()
  mptcp_get_options()
    mptcp_parse_option()             copies the token from the packet
  subflow_req->token = mp_opt.token;
  subflow_token_join_request()
    mptcp_token_get_sock()           no check for token 0

mptcp_token_join_cookie_init_state(), the userspace path manager and
mptcp_diag also call mptcp_token_get_sock(). The only caller of
mptcp_token_exists() is the MP_CAPABLE syncookie branch of
subflow_check_req(), which passes a locally generated token.

The unhashed test in mptcp_token_get_sock() covers most of this, but can it
still miss a dying msk on weakly ordered CPUs? mptcp_token_destroy() clears
the token after dropping the bucket lock:

	spin_unlock_bh(&bucket->lock);
	WRITE_ONCE(msk->token, 0);

The unlock only has release semantics, so a lockless reader already positioned
on that msk in bucket 0 might see token == 0 while still seeing the old
non-NULL pprev. This window is narrow and comes from reading the code, it has
not been reproduced.

Should the check move to the top of mptcp_token_get_sock(), before
rcu_read_lock()?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but the new
check makes it explicit: should mptcp_token_exists() return true for token 0
rather than false?

NULL converts to false here, and the only caller, subflow_check_req() in
net/mptcp/subflow.c, takes false to mean that the token is free to use:

	if (mptcp_token_exists(subflow_req->token)) {
		if (retries-- > 0)
			goto again;
		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
	} else {
		subflow_req->mp_capable = 1;
	}

__token_bucket_busy() gives the opposite answer and always treats token 0 as
busy:

	return !token || t->chain_len >= TOKEN_MAX_CHAIN_LEN ||

If syncookies are active and the random local_key hashes to token 0, the key
is advertised to the client without a retry. The final ACK then fails:

mptcp_subflow_init_cookie_req()
  mptcp_token_new_request()
    __token_bucket_busy()            true for token 0
    return -EBUSY;

The request is freed and that connection attempt fails after the client has
completed its side of the handshake. The odds are about 1 in 2^32 per
MP_CAPABLE SYN handled with syncookies, and the peer cannot choose the key.

If a zero check stays in mptcp_token_exists(), would returning true be better,
so that the caller generates a new key?

>  	rcu_read_lock();
>  	bucket = token_bucket(token);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_B18CF480B2D00B79FB536280A75524DB2F07%40qq.com
