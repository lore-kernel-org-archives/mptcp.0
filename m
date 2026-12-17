Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501780;
	b=RcDDkx6GIspE3BXAUcw88JT5eVrEFUknNDZu3OcDyV9rR2Lot/hte8FzPs5ro0o2zH9x
	 rZhC8OWwlEtTKd67/o+A72mrgQz9s38IyL9KTH37ZWntCXlUjm7T47rNCaTBCUMFa1SWh
	 MwUd12VRB+4wFwTr15QMEFu92A5Y0fUtVLOplYyX1eFg8HMyqkMOxjgBejI5+aSU2WrUu
	 U/sUz8F02xBysejYow18yG/Fu0tXD4QvHdo0YrLxFUIDLoVnsxgetmvOb/OlvcVRqOtPW
	 66BKiZHpNpG8mGj6fjvutMLYHCY//vgmNTCLyM6JW5zexquJRA6L9UyeXm2Vt2lCX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501780;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZnJ8qwG2sRG9682TEyVEebWErA3T2V/g0VfboOKF9kQ=;
	b=u9EpCeGiNnmJfM+rQ3DLo+rtwXie7okdvrTYEmL4izJ4UMDckxB2tIC36AtCFMzC4/qM
	 IMkB8aI2FpdMBsrOrNZYa2pszo5KtG8u08ABdhoZ64uXIoLaiuTlRCi6LvHPd5ulNxmj3
	 lv1evujcjL7PHq29CkzxLNNi5fDHOSHEIe2F+jQz32LRTZYhN0/tMaevbPrV4dQG0CdgH
	 fjpE7jKr18As5m5JmSxGAAR6yjJbFhhDgGHms/HzCWJb8GXoayEHhfRBhJZhozD5Hj5Xo
	 WmmT/HF2FU5UV080iObRucjeYh3EyzoSnFLjUlLQ0Sc2cjK+32meEI/oIq9X89fk6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT2D3Z+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7A8606A32C;
	Thu, 17 Dec 2026 10:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT2D3Z+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671E51F01564;
	Thu, 17 Dec 2026 10:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501780;
	bh=ZnJ8qwG2sRG9682TEyVEebWErA3T2V/g0VfboOKF9kQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OT2D3Z+xa+YWztiaXko3Wh8En3bclbrcCYoJmWRSDO1ApTMvczAKiZIhkfpXbUI2/
	 QHr6zWM7Ps8rLsezCBjUk2zIYMt9gmDd6zoxLRchN7PppuiO8MORZ4VmhorjDggpWy
	 M/H9zC2Mgh1P5F73lHXf1C13yQyeH86FXnA1xRjE3PmwD2F7opyCYyTw+vvCnC/8lh
	 9b3iDcUSYWrMjjtfuosf3CCUSZZTQTpVB+wjHcNCbX5cJFYCTTlMRw0pIKQhzBU6pL
	 /vl2gl/WtgZRq53/FqU6xTCJ3fVDIySmQvmy1K4gDHUTTd8vh7URctd6xxLxwH2O9x
	 9vEHJf0aTeQOQ==
Message-ID: <12ea2591-7c58-4dbb-af95-a276f5c3454f@kernel.org>
Date: Thu, 17 Dec 2026 11:02:44 +0100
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
Subject: Re: [PATCH net 9/9] mptcp: continue the last mapping after a fallback
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, cpaasch@openai.com, fw@strlen.de,
 dmytro@shytyi.net, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 mason@kernel.org, stable@vger.kernel.org
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-9-39063154cdfb@kernel.org>
 <179744129009.3136.8002242400937033710@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179744129009.3136.8002242400937033710@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 16/12/2026 18:14, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> 
> If only the receiver falls back, can this deliver resent data to the
> application a second time, as new in-order data?

Yes, but this is not new: without the probe from your example, the
previous dummy mapping also put this resent data at ack_seq. This needs
a reinjection queued before the receiver stopped sending DATA_ACKs, and
a middlebox stripping its DSS. A patch for net-next, on the MPTCP ML,
resets the subflow in this case, instead of falling back, as suggested
by RFC 8684.

(...)

> A smaller point on the trailers: the commit message relies on 2bf5f1f400fa
> for the Linux-to-Linux behavior, but the Cc: stable line has no
> prerequisite note. 2bf5f1f400fa is already upstream and carries Cc: stable.
> Its Fixes target, 119d51e225fe, is older than 2834f8edd74d, so stable trees
> taking this patch should normally have it already. Would it still be worth
> noting the dependency next to Cc: stable?

No: I don't see the point if as mentioned, the stable trees taking this
patch already have it...

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

