Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385888;
	b=UK9DqRrnYrIvwxNrGP0C2UDnWi3oUA2SeP8Ivo5NqJpOgT+osWyZmxcFO2mNIYaK+LEc
	 jXAikhn62VRIgNqrLNUl/uDi52f9rSY8n3ZZjAtKRIMTJphkxtAL4gSYpzKhYThhc0YCy
	 +47/eF4c2JWpmQklP0nrbQrbk4RZ/nKlUJOPVaB7JTJx6IIRyRdB9l5NrQjF0RMXYHwuD
	 PH4Hw1dlpeXVZMtXw7uhwu4hUO0+utkQKhe45Cl/biexoJzHiotRAzDZnsBCn6XnRme84
	 c0Ly7iDWnGGYrBumC3UVTuQeC15YVigsLeFQFLgVOxlhgRZtyH1acpkh32uMlqqiZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385888;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=caw81JV5z2JvW/lBfeKWryD0aaHxryMLQDUExBO0U1U=;
	b=B1O3kjyN0dAL0SkOEZC98JDjqOFQ4lmxhgQl2Z8DLwqqgZ0FXI16wAO4YWxfzMjYxPFp
	 UdFtFkNuZUcA9xHyOIgcYlaurXWiEyHaDkRVBfIBXePHWjUALqsWeULxZ3Xu+5wIh/Bx2
	 kgrAN2H/RYzvHuOtOCetxI4V32pIZoHqsS7mURq+tqOLUGHlzY4mha0OA8vylCUqbqmy/
	 ixQJUeJZyGVWxjqo2nZ7nc4Z+HWDv7m8ltvPFtapO2L7ahhhTvcZws38xOBxF7wEkJpGS
	 hYiMjBKXW6jZyIerXJ/9rk+m0SFbTIyYB+BNvDzdWu3MuWA3DaxJkpse+ZMnOM+TgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOxQsXS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFF0606A322;
	Fri,  4 Dec 2026 12:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOxQsXS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9AB31F000CE;
	Fri,  4 Dec 2026 12:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385888;
	bh=caw81JV5z2JvW/lBfeKWryD0aaHxryMLQDUExBO0U1U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bOxQsXS0AcplR2CKEDbyTU0/FXdrfQH3/p6EiMuqKiAqIZZWx7OLwPBFX9u9ONRQk
	 c3Lzcg/GE1wdeDckzEhnY2cOzgRGjk8f+pCrYKmM2eV++F0L2wPEQ77F7XzZYLDon7
	 I6yFkOOY+TONClcleotu6qEj8DQdwG/SU+d4+v0LkGqF5tc0+/zt+E44S8GSFN8D7j
	 snNUMFiCEZne6RBxgRMD55cv2C5d4tU8HbwbgXqcHlZZPKf2yYg4P24IzeC6iPWAKB
	 jvNRUpOLQWdGH5LnaJKK53PlmjaWNm2MugA3DH1NxGu7mp9TFC5nmvOzr2BEyYLm2d
	 fvcZNVfMk+XaA==
Message-ID: <58146e18-d462-4fa1-a22d-180c4aa3cbd1@kernel.org>
Date: Fri, 4 Dec 2026 13:04:38 +0100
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
Subject: Re: [PATCH net 3/9] mptcp: limit an orphan probing a zero window
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, mason@kernel.org, stable@vger.kernel.org
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-3-9f03efcb1a17@kernel.org>
 <179633471049.3146.15947480918525815086@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179633471049.3146.15947480918525815086@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 03/12/2026 22:51, netdev-bot+sashiko@kernel.org wrote:

(...)

> [Severity: Medium]
> Can icsk_rto ever reach tcp_rto_max() here when
> net.ipv4.tcp_thin_linear_timeouts=1?

No, but this needs this non-default sysctl, and a peer shrinking its
window to zero with data in flight. Such orphans are then still limited
by tcp_max_orphans and the TCP memory limits, since patch 4. This can be
improved in net-next.

(...)

> [Severity: High]
> For an idle subflow with packets_out == 0 and no send head, this always
> returns false. With default settings, could a remote peer use a second,
> idle backup subflow to keep the orphan forever?

Yes, a misbehaving peer could do that, by sending pure ACKs on this idle
backup subflow. As with a peer acking the data at the TCP level only,
the case mentioned in patch 4, such orphans are then limited by
tcp_max_orphans and the TCP memory limits. That's not a regression, so I
suggest looking at not counting such idle subflows in a follow-up.

(...)

> [Severity: Medium]
> Should this also check MPTCP-level progress?

(...)

> This needs a misbehaving peer that withholds DATA_ACK while still
> sending TCP ACKs.

Yep, again, this is the case mentioned in patch 4: these orphans are now
limited as the TCP ones, by tcp_max_orphans and the TCP memory limits.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

