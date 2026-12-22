Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929929;
	b=AmZIQ0vBhBt7z+GXkeDxQ55o3w0KhPyi2abofJaFTpAX1MrriBFXp0ApKZrkeMfo6rP8
	 C33dNinrgQJoQR7M8sSFmTZSz+WA2ykv3PiRc/0MRkeliL8H2i2JFKhxuiLOQOEHYtwqh
	 dvSKwihF2mf0Hv6NzvRUK16m987em7LjH8l2GJ6mGGF8+agX/qqP3Xl8OEeywpYirbqtx
	 mXxVIVs1y6EZeMynCae7+9X6uArSX/8SV+Qv28B1UIpXcpdsHBg4C6NkvaR0x9FqOjhZ/
	 nhAwFnLDTlDDg+6H44rbivQd+B2P7cjAJ3gZhwk/vp0DoqF8mNJ772+kZVRhxqtn45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929929;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6DRxnZytpoUN+dQluvVoH1LPJ3TUJzxsHggeyad/mjk=;
	b=h0cpiZGApBZ3eo5JQszbSp1jK0LJQwH9NIhv8LrPkb+LuPan+Cz1jY6YJC4t/L0Kq8c/
	 9dikaHnLCPn4OeJ9HnbWf3SWynZEj7gCQGlP0huWONfw3U2GuvNm4GQ31jF+wrQy2RJPv
	 EbS65jTXE9UdfKDW883h03eGlU9J6yFPldHO4yE7QZCgC0awUJk/J6jOZuSXHBHZE6NMA
	 pVAb+ayQw2HNd+iReUfL8lEpqCsRXmk0kWTl2Slnw6C53UEIGu6Q0SVqzYfezZtKNPCT7
	 xGaNB4ASpRYEpkwdbvk4w2S3MWGB742fLsb0z0jwzxbs0nD3uTuFP9TqD1kHDXiYSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlQhBMMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA51606A31A;
	Tue, 22 Dec 2026 08:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlQhBMMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94771F000DA;
	Tue, 22 Dec 2026 08:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929929;
	bh=6DRxnZytpoUN+dQluvVoH1LPJ3TUJzxsHggeyad/mjk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JlQhBMMKLTYHEgn9PZpH4rA8Cm1g9GqcQYUKeOWxs+S3A3q+MUiScrPt5X5eQYtX1
	 /eYAKt5I6q+83srMsV+YwDwJXY8SQgHF0Fj51FEGzspxoLxYXoDRzlD+NYT3lBij8Z
	 FcSlGulVzcnCinULAsjQ0+fqgp+j/1HqWyDmjmC9UFew/rWPX3+KxFpk9egEmgeDGG
	 3FGuNqQ8ikWNrR3bkEeqdM4SeaOtr7fSMlRtELt1lLRgDbwEHJGfntufNYvmluxwRd
	 mfxWTCRhkqrHfLlm0U/NsdhnmKXyGSOj8XxhnuQ/ndbSn1vm5r22aK0b9RlvT/gN9L
	 d4TDVQtbq7qiw==
Message-ID: <ae19b726-42cd-44b9-a44d-38e719d81342@kernel.org>
Date: Tue, 22 Dec 2026 09:58:44 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
Content-Language: fr
To: whipsee@icloud.com
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, martineau@kernel.org,
 geliang@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, horms@kernel.org,
 Paolo Abeni <pabeni@redhat.com>
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
 <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mihalis,

On 22/12/2026 09:20, Paolo Abeni wrote:
> On 12/21/26 20:51, whipsee@icloud.com wrote:
>> tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
>> lock, takes a reference on each of them, drops the lock and fills the
>> netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
>> icsk_ulp_ops and then calls subflow_get_info().

(...)

> You sent the same patch 3 times in a few mins, every time with a different
> formal error. Please read carefully the process documentation, experiment
> locally till you are sure to get it right, and wait at least 48h more
> before re-submitting.

Thank you for the fix. Additionally, a fix for the same issue has
already been shared earlier:

https://lore.kernel.org/20261221210317.1610900-1-matthewmckeever767@gmail.com

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

