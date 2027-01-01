Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797369;
	b=uV3j7ewt9babJMjkdzIm/nDnkP7bxC/vSTU9aml/WTmWEwxXLla+c5RwulqLTFttWhLc
	 QsYB5XQu4DE4QqxVoJViJjVb5aAglMulucvFNXkzVYIC1ocgLyD4MFVGsezHqfXeI8Ygf
	 DX/ksd5pBX/3IdZj3D7Cd1F7szmryJkiKifGKjEROa3QtWcbJSwKn8dwRQFf4LQ7SeQgs
	 37+jx9kezAVwpwUiN9/j6WLl6K+H0t0jxUsYqSwgNTxs/0tLWUQIJmRODtIp0qeCkpEZT
	 LAn1Pwg6U0xHx1Q5RrDb+Ilp40MQirYP1GGGw4KHS/5iJCpcwAsf5VnpvyyxiYFoyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797369;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TDrSmmCCDkzn904FV6braD1LzhsOiwR4skIXL9CWxcM=;
	b=4J7KaMsv6lqhsttU9WUk+zij8UXEYlIPq5wonuEbtBL42tBjm0Cwk1i4c2/Bnwzxx+qB
	 q2OcveaFf/gapJOnze9MPlS27uSBAp0A9P0ZjURQXKAxrW/T4TGLNp5Nm8ovz/FFbNYoc
	 tLjPuad93fs4SSpq3huCBbtctMHwxWlhtFZ3q3EM6EEYi1Gk27nzjL986gxQfoklFCWtu
	 uqcStBV8CYTB9m3G6m38P+1jdCauRa6xkS3V8tLq7GlGaawMiPQKXvRbXutOGV3SIBs9g
	 oP2GeM7JUGRhvAVHufNAHalbrSOPsztiEcDYAcZK/A3BBKpAWc5ZV7eL/5p6x9wHS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBm8SgCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82868606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBm8SgCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF1C91F000CA;
	Fri,  1 Jan 2027 09:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797369;
	bh=TDrSmmCCDkzn904FV6braD1LzhsOiwR4skIXL9CWxcM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gBm8SgCiHK+L7BjEK9BPxN0iJQ28Yr8nbGut9atVBHaXwNfVlZdVgNqFgSW2uhY4+
	 ZG+ZpHVnt8PKiU0HgCN1zbv0wHlr8NUfTImHAOjbXh6b57CziVzc2/g1XgWkqNaOiW
	 0kmuV3nfq2kq+AoAl4wxeY3J6ldxwyTzqIROgT7lMymoR6+oDMd38941VS55agA+LI
	 BuFQ8ybG+ENX3NSVRy8hQRhZvZP+Ag7MJ2jwNikKbaSHkSrMTfG5nravptS1cisO1p
	 /rD7QPf8ZHfF0s8lrcX13c3aZDkVJ5f1Oj18HtKuNWDNBoCYpOLQFBHRqZ6A5Md/E0
	 6s4WWNkdw0yKQ==
Subject: Re: [PATCH mptcp-next v9 08/13] mptcp: syncookies: retry if token
 bucket is full
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:08 +0000
Message-ID: <179879736844.3131.5696028554081780275@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-8-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-8-1d4dd1835388@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The kernel-doc added for mptcp_token_busy() in net/mptcp/token.c
  has an incomplete return description.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  of mptcp_token_new_request() in net/mptcp/token.c (lines 98-104) says…

--

mptcp: syncookies: retry if token bucket is full

With SYN cookies, the token check done when receiving the SYN now also
refuses a zero token or a token whose bucket is full, so that another key can
be tried instead of falling back to TCP when the ACK is received. The helper
is renamed from mptcp_token_exists() to mptcp_token_busy(), and chain_len
updates now use WRITE_ONCE() to pair with the new lockless read.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 3429b43a9f7c3..a692146ab330c 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -127,7 +127,7 @@ int mptcp_token_new_request(struct request_sock *req)
>  	}
>  
>  	hlist_nulls_add_head_rcu(&subflow_req->token_node, &bucket->req_chain);
> -	bucket->chain_len++;
> +	WRITE_ONCE(bucket->chain_len, bucket->chain_len + 1);
>  	spin_unlock_bh(&bucket->lock);
>  	return 0;
>  }

[Severity: Low]
This isn't a bug introduced by this patch, but is the existing kernel-doc of
mptcp_token_new_request() in net/mptcp/token.c accurate about the local key?

It says:

 * It creates a unique token to identify the new mptcp connection,
 * a secret local key and the initial data sequence number (idsn).

The function only reads subflow_req->local_key, to derive the token and the
idsn from it:

	mptcp_crypto_key_sha(subflow_req->local_key,
			     &subflow_req->token,
			     &subflow_req->idsn);

The key has to be set by the callers in net/mptcp/subflow.c beforehand.

subflow_check_req() generates a random non-zero key:

	do {
		get_random_bytes(&subflow_req->local_key, sizeof(subflow_req->local_key));
	} while (subflow_req->local_key == 0);

mptcp_subflow_init_cookie_req() takes it from the received ACK:

	subflow_req->local_key = mp_opt.rcvr_key;

Could the description say that local_key must be initialized by the caller?

[ ... ]

> @@ -256,16 +256,27 @@ bool mptcp_token_accept(struct mptcp_subflow_request_sock *req,
>  	return ret;
>  }
>  
> -bool mptcp_token_exists(u32 token)
> +/**
> + * mptcp_token_busy - check if a token is not available for a new connection
> + * @token: token to check, not added yet: with SYN cookies
> + *
> + * Nothing is reserved: this token can still be refused later on by
> + * mptcp_token_new_request(), which also checks the pending requests.
> + *
> + * Return: true if this token is already used, or if its bucket is full.

[Severity: Low]
This isn't a runtime bug, but should the Return: line of mptcp_token_busy()
in net/mptcp/token.c also mention the zero token?

When the hash of the local_key generated in subflow_check_req() gives a token
of 0, the function returns true whatever the bucket occupancy, and even if no
socket uses that token:

	if (!token || READ_ONCE(bucket->chain_len) >= TOKEN_MAX_CHAIN_LEN)
		return true;

This matches __token_bucket_busy(), and the commit message does mention this
case ("or if it is 0"), but the kernel-doc does not.

Maybe something like this?

 * Return: true if this token is invalid (0), already used, or if its bucket
 * is full.

> + */
> +bool mptcp_token_busy(u32 token)
>  {
>  	struct hlist_nulls_node *pos;
>  	struct token_bucket *bucket;
>  	struct mptcp_sock *msk;
>  	struct sock *sk;
>  
> -	rcu_read_lock();
>  	bucket = token_bucket(token);
> +	if (!token || READ_ONCE(bucket->chain_len) >= TOKEN_MAX_CHAIN_LEN)
> +		return true;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
