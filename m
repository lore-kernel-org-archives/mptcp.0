Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617538;
	b=x40lpfWsu02WFZj9ra6BzOcezoDDHkF2cGvz5Cn132grgQLuMWush7zdSoqwn7Okx3U7
	 XCJYU0EaGQRP2d28WTHroC3Dcd5kz9E0Q9ejVP7uNHAyhO5u+Z+DrgptUzYgILRFOCBFZ
	 uEdr1HFtdSsA+tXXCr2/+kM9E2XX3MQRwHnHSzTYIpstftqMDVirg0XuAkL8QO6qk7kfi
	 MWVUfl94fcvwRFN4d0PBVYIpbjXpjWl9AdrCiuNQ/GAi4iEAUBO6iWxokmcV3/JClpFCH
	 5Ku/yiTxNQ+k6XUG4HcMn37UAAkhLfNDKpxM4h1Z1fa8dH33X8OUMTU5YAriNgySV3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
	b=SUlMvwAEDSiinKag+cX86TKikvWCX8fh3B50TIPFKGdMZrwuf4BpScOlYWFPPYedGzif
	 FvPHyXasAJvYsf9PdQvCXYhEzbZCd9RMPbT57S0wMwdOxqkcIt5M+uR1qa6OFjEMudXJV
	 OPzHWivBOS7XwGFhYlX89pcje9z+kPyMoFJXWn8RKXMRwUQ3yagAP+4opGVhH/Ne+YpP+
	 JVb0hZJpVZXG/y/aa/VmF/xatyJLE0sb7BnfOfJ9i4+rEB9jnQ9XP4psvQLsEbqC4f+HR
	 1NuGkq9aZGzZyZ6sJtqQ92UEGi//SMPCSmZJhVLRG54soBsgq5l0v35HXLpuexkW+6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mSmsdWIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740F6606A69B
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 04:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740F6606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mSmsdWIk
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so3443004c88.1
        for <mptcp@lists.linux.dev>; Sun, 06 Dec 2026 20:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617537; cv=none;
        d=google.com; s=arc-20260327;
        b=YiZ79LIe1XO+XMwJnvjJVeR4NssjZvHXe9/xzgaf2YrC8Tv/aJEipHoBQxGbv4O3Qr
         3IhxJmlx1UM+ez3IK6KHJRcqpGXuis6WnfGATwGkjR7ACtFxK4+SvArTy8wEKYdZTXyj
         QU7xZQfoqFnT97r8HDttDiv5dMPZAiEeVa20vRZdvl1YyPE7F6a4CYcA7wxUTGlkcrqB
         CwlTb3Q9Mse/pF2quoG4RojMaks5EXqrRByWNY9Zth9Z6kYQ6x2Gn8M0PhnIs2z1niSt
         BuQkMLat5PU1vQs8U4KmqlgbbRSqNlU/Jc0s/LF5Ce0o2s1RajVk4D2SVzUR9FSjAi4d
         rVhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        fh=2LFF7tqwnh3QLlw56QkYFTBrS7ekMSQ8POoKZ2jLbgE=;
        b=Rq0lzKbEfAsKNFmmqTS45WV6kjPc5fwqnu8nsWKmAoXT+djJ9Nr6QUha4TYzvP5NG2
         0pgrzhZqWphDVw+x9wn5PCUJQkXUteu/uaY/Qf3O10Y1bOwCQZYh3zLyLthioVW6lw5E
         SX05hKVgjA8QgrnEgepiqrAzYFIgM59bcxRlp/IV4rNMRJXFOF/xTf3oXO/f0cRKPCvB
         NBaiSjBvAzIrTHzwa6AtTNc2eqSWFvaVTgqDyyHkIULTpoqblqXjPxhUtrcXuF1GLHgs
         7AmzmlmYfLVUIZYvhZ46q9srjxajMd7NL3OyOEaYyblzNJJ+nNdGtOUQhcj8qpqgZTfF
         8tuQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796617537; x=1797222337; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        b=mSmsdWIkfHm5FuBVP+TZnbmhWOVJWzfO4q5Gf3P7h4Sax7iydJopPoIPm6SgQK6CZl
         IwCscX1lmBrr6Pp2j6yNovw54bIDUv60CIgJx/hp+dQzwuZHLEdSgZAINsSbRFndvQMW
         jSLlwtZDZ4E0375YeGvNisSS15ySATz+qOpAWW/t/iOb6mUacb5p/+KoF1PdC3P7DA5v
         JSGaExENOUWZKphbYr7w6pLA1r7XIIs9hZ3gSuRCb9lvBnSrPNr98QLnbDE+AjILI5Kw
         P64C22zN4lwvOhdF3tSGFE7afCvZJriG25Xo3ulr/+8rGfGltxEcwxpw2iBAetYcgubr
         zPtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617537; x=1797222337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        b=MFaca9o5gvty+ROOocp1KkZUkv/WCxAh83UzZD+s0MCgyN8sxAHQzvPsjmtgxPpuc3
         0nPROMRP1D+sb4nGCJ7E0y9mBiHZkQXf9my+IlEiXrfI9Acv3/jK1CGJdKXirC2puOqZ
         8iPNgTysGNWFLXhQGoUuho++ikVPXzurknJLeanU7b4oOcfMf09jqNZ/XSJ6HF9hRYJV
         IYvidY7zcTLSiJksbw1D+aJTS8vnTtKQqjs8n7b94R9VAJYkROOTmRbkOjAb/Vi0WS7L
         rz0uqShoXb47rsgMkJQEgOo/uC22o6HRb9aUREIQcQIwSH8fCSpiNvBkDYsThVvth2Jq
         xX0g==
X-Forwarded-Encrypted: i=1; AL+hErF3LFNYjneRQCbB4oG1lPOhHdWJsgZO2NCfoHTIpYl9wtxIpwZfjQDwaSkTGjOziQHvTb6JDA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ouA68BIPDL98ksiSCGpQDssTyXEfXj56V2NJFKPSSbeGMjC2v
	GaenQr/KrTXB2p4FtQ5JFGfd0XRzgxKW49+QgdYlByumpFsse336szH5pkH31/Skn4AVP1RA5+o
	6x1Ao/L+y79M5unc5m8JBp6kh88aY+J/4E/6SyR1i
X-Gm-Gg: AZFdTZdxUVAgOOsBAVdOoaYRB+6CyMbah80khpxs7qNyliV26+elGwPHF6pY0Nbma/l
	vBKV99/W5BabtyPcEsrPpqJWaadJEe8n9I012KeUE+vhuHHgz+1XY8tRT805kiws1GM2/1U0yD7
	N0Sx1kG6qisuIZy/C1OmQtAiA+iPLEyp0ULWvbDK28FSelcbwOvD4U49PvP6a7MNw8kRKziJ+LA
	mSP6prp0X6vMF9WYDijE3lmQhCntdX++LNe4hj1DhRDZgFIkG0NRtO2NXrhGKTpZruyKngkGgm2
	9Pk+dgGbqzR4MGn10SaakipBqcOLA+4vLHg4GyUsGwToetwdedE4lt/bYeMsLy81Au5yuCg16Dp
	D7rABxqZIfe7tkNQl8GZ2ZcpiBgAqcF8M12+8vL6ZeJA2dxsQQ/rPcSPaQ4OWhpaO666cS0qUyR
	a3UV7TalSzj5nISb8cOwlDZPUjgDqsRCURsvFZXNQqwdlu6KyM
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1b5d705e2d9mr9337064c88.5.1796617535851; Sun, 06 Dec 2026
 20:25:35 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205172057.53933-2-bestswngs@gmail.com>
In-Reply-To: <20261205172057.53933-2-bestswngs@gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Sun, 6 Dec 2026 20:25:23 -0800
X-Gm-Features: Aa3M54olAiuvu5Kn4DQQ57avolOIU92zW0RlAhHlijRv2hG1ZW6E9JtPlnPdLY0
Message-ID: <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Weiming Shi <bestswngs@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Xin Long <lucien.xin@gmail.com>, netdev@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-sctp@vger.kernel.org, bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> wr=
ote:
>
> sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. With
> init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> calls security_sk_clone() while newsk is still half-initialized and
> newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state in
> sk_fullsock(), dereferences sk_bpf_storage, and calls
> refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> cause early free after sk_clone() sets it to 2, or refcount saturation
> and underflow in sock_put():
>
>   refcount_t: underflow; use-after-free.
>   kernel BUG at lib/refcount.c:37!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
>   Call Trace:
>    <IRQ>
>    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
>    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
>    bpf_trampoline_6442635922+0x4c/0xb4
>    sk_filter_charge (net/core/filter.c:1255)
>    sk_clone (net/core/sock.c:2594)
>    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
>    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
>    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
>    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
>    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
>   Kernel panic - not syncing: Fatal exception
>
> Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() to
> after the clone is initialized and before it is exposed: before
> security_inet_csk_clone() in inet_csk_clone_lock() and
> mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> sctp_clone_sock().
>
> Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM progra=
ms")
> Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> Assisted-by: LLM

This tag is obsolete.


> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_lock(=
),
>     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima). Pla=
ce
>     it before sctp_sock_migrate() in sctp_clone_sock(), since migration
>     already exposes and unlocks newsk via assoc->base.sk.
>   - Document the caller requirement in sk_clone().
> v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@gma=
il.com/
>
>  include/net/bpf_sk_storage.h    |  7 +++++++
>  net/core/bpf_sk_storage.c       |  7 -------
>  net/core/sock.c                 | 12 ++++++++----
>  net/ipv4/inet_connection_sock.c |  1 +
>  net/mptcp/protocol.c            |  1 +
>  net/sctp/socket.c               |  2 ++
>  6 files changed, 19 insertions(+), 11 deletions(-)
>
> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
> index 2926f1f00d65..6435c319ef11 100644
> --- a/include/net/bpf_sk_storage.h
> +++ b/include/net/bpf_sk_storage.h
> @@ -29,6 +29,10 @@ struct sk_buff;
>  struct nlattr;
>
>  #ifdef CONFIG_BPF_SYSCALL
> +static inline void bpf_sk_storage_init(struct sock *sk)
> +{
> +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> +}
>  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
>  struct bpf_sk_storage_diag *
>  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag =
*diag,
>                             int stg_array_type,
>                             unsigned int *res_diag_size);
>  #else
> +static inline void bpf_sk_storage_init(struct sock *sk)
> +{
> +}
>  static inline int bpf_sk_storage_clone(const struct sock *sk,
>                                        struct sock *newsk)
>  {
> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> index 1c59300af05c..02203b89e16e 100644
> --- a/net/core/bpf_sk_storage.c
> +++ b/net/core/bpf_sk_storage.c
> @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, stru=
ct sock *newsk)
>         if (!sk_storage || hlist_empty(&sk_storage->list))
>                 goto out;
>
> -       /*
> -        * The maps lead to newsk as soon as an element is linked, but
> -        * sk_clone() sets sk_refcnt only later.  Until then it holds wha=
tever
> -        * the slab object held before: no reference can be had yet.
> -        */
> -       refcount_set(&newsk->sk_refcnt, 0);
> -
>         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
>                 struct bpf_local_storage_elem *copy_selem;
>                 struct bpf_local_storage_map *smap;

Why are these churn still needed ?


> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5675053625e6..a4c0075aa4c4 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const struc=
t sock *osk)
>
>  #ifdef CONFIG_SECURITY_NETWORK
>         nsk->sk_security =3D sptr;
> -       security_sk_clone(osk, nsk);
>  #endif
>  }
>
> @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto *pr=
ot, gfp_t priority,
>                 sk =3D kmalloc(prot->obj_size, priority);
>
>         if (sk !=3D NULL) {
> +               if (!(priority & __GFP_ZERO)) {
> +                       refcount_set(&sk->sk_refcnt, 0);
> +                       WRITE_ONCE(sk->sk_state, 0);
> +                       bpf_sk_storage_init(sk);
> +               }

Same.


>                 if (security_sk_alloc(sk, family, priority))
>                         goto out_free;
>
> @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
>   *
>   * If @lock is true, the clone is locked by bh_lock_sock(), and
>   * caller must unlock socket even in error path by bh_unlock_sock().
> + * Caller must call security_sk_clone() once the clone is initialized
> + * and before exposing it to concurrent readers.
>   */

No need to add doc.

---
pw-bot: cr
